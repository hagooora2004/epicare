import 'package:flutter/material.dart';
import 'package:epic_care/core/constants/app_colors.dart';

enum DeviceConnectionStatus { disconnected, stable }

class DeviceStatusCard extends StatelessWidget {
  final DeviceConnectionStatus status;
  final String? ecgValue;
  final String? emgValue;
  final String? movValue;
  final VoidCallback? onTapConnect;

  const DeviceStatusCard({
    super.key,
    this.status = DeviceConnectionStatus.disconnected,
    this.ecgValue,
    this.emgValue,
    this.movValue,
    this.onTapConnect,
  });

  bool get _isConnected => status == DeviceConnectionStatus.stable;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Device icon
          _buildStatusIcon(),
          const SizedBox(height: 12),

          // Status text
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '✨ ',
                style: TextStyle(fontSize: 14),
              ),
              Text(
                'Status: ${_isConnected ? 'Stable' : 'Disconnected'}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ECG / EMG / MOV metrics
          _buildMetricsRow(),
          const SizedBox(height: 16),

          // Tap to Connect button (only when disconnected)
          if (!_isConnected)
            GestureDetector(
              onTap: onTapConnect,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Tap To Connect',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.bluetooth,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusIcon() {
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _isConnected
            ? AppColors.success.withValues(alpha: 0.12)
            : AppColors.primaryP100.withValues(alpha: 0.5),
        border: Border.all(
          color: _isConnected
              ? AppColors.success.withValues(alpha: 0.3)
              : AppColors.primaryP100,
          width: 2,
        ),
      ),
      child: Icon(
        _isConnected ? Icons.check_circle_outline : Icons.sensors_off_outlined,
        size: 36,
        color: _isConnected ? AppColors.success : AppColors.textSecondary,
      ),
    );
  }

  Widget _buildMetricsRow() {
    return Container(
      decoration: BoxDecoration(
        color: _isConnected
            ? AppColors.success.withValues(alpha: 0.08)
            : AppColors.primaryP100.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: [
          _buildMetricItem('ECG', ecgValue),
          _buildMetricDivider(),
          _buildMetricItem('EMG', emgValue),
          _buildMetricDivider(),
          _buildMetricItem('MOV', movValue),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String label, String? value) {
    final displayValue = _isConnected ? (value ?? 'Normal') : '--';
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _isConnected ? AppColors.success : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            displayValue,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _isConnected
                  ? AppColors.success
                  : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricDivider() {
    return Container(
      width: 1,
      height: 30,
      color: _isConnected
          ? AppColors.success.withValues(alpha: 0.2)
          : AppColors.textHint.withValues(alpha: 0.3),
    );
  }
}
