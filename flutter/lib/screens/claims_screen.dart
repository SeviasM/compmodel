import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/claim.dart';
import '../database/database_helper.dart';
import '../widgets/claim_card.dart';
import '../utils/theme.dart';
import 'submit_claim_screen.dart';

/// Claims screen displaying user's claim history
class ClaimsScreen extends StatefulWidget {
  final User user;

  const ClaimsScreen({super.key, required this.user});

  @override
  State<ClaimsScreen> createState() => _ClaimsScreenState();
}

class _ClaimsScreenState extends State<ClaimsScreen> {
  List<Claim> _claims = [];
  List<Claim> _filteredClaims = [];
  bool _isLoading = true;
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadClaims();
  }

  /// Load claims from database
  Future<void> _loadClaims() async {
    setState(() => _isLoading = true);

    try {
      final claims =
          await DatabaseHelper.instance.getClaimsByUserId(widget.user.id!);
      setState(() {
        _claims = claims;
        _applyFilter();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to load claims'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  /// Apply filter to claims list
  void _applyFilter() {
    if (_selectedFilter == 'All') {
      _filteredClaims = _claims;
    } else {
      _filteredClaims = _claims
          .where((claim) =>
              claim.status.toLowerCase() == _selectedFilter.toLowerCase())
          .toList();
    }
  }

  /// Handle filter selection
  void _handleFilterChange(String filter) {
    setState(() {
      _selectedFilter = filter;
      _applyFilter();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('My Claims'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    isSelected: _selectedFilter == 'All',
                    onTap: () => _handleFilterChange('All'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Pending',
                    isSelected: _selectedFilter == 'Pending',
                    onTap: () => _handleFilterChange('Pending'),
                    color: AppTheme.pendingColor,
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Approved',
                    isSelected: _selectedFilter == 'Approved',
                    onTap: () => _handleFilterChange('Approved'),
                    color: AppTheme.approvedColor,
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Rejected',
                    isSelected: _selectedFilter == 'Rejected',
                    onTap: () => _handleFilterChange('Rejected'),
                    color: AppTheme.rejectedColor,
                  ),
                ],
              ),
            ),
          ),

          // Claims list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredClaims.isEmpty
                    ? _EmptyState(filter: _selectedFilter)
                    : RefreshIndicator(
                        onRefresh: _loadClaims,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredClaims.length,
                          itemBuilder: (context, index) {
                            final claim = _filteredClaims[index];
                            return ClaimCard(
                              claim: claim,
                              onTap: () {
                                _showClaimDetails(claim);
                              },
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SubmitClaimScreen(user: widget.user),
            ),
          );
          _loadClaims(); // Refresh list after returning
        },
        icon: const Icon(Icons.add),
        label: const Text('New Claim'),
        backgroundColor: AppTheme.accentColor,
      ),
    );
  }

  /// Show claim details dialog
  void _showClaimDetails(Claim claim) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(claim.claimTitle),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow(label: 'Claim ID', value: '#${claim.id}'),
            _DetailRow(
                label: 'Amount', value: 'R ${claim.amount.toStringAsFixed(2)}'),
            _DetailRow(label: 'Status', value: claim.status),
            _DetailRow(
                label: 'Date',
                value:
                    '${claim.date.day}/${claim.date.month}/${claim.date.year}'),
            if (claim.document != null)
              _DetailRow(label: 'Document', value: claim.document!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

/// Filter chip widget
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? AppTheme.primaryColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? chipColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

/// Empty state widget
class _EmptyState extends StatelessWidget {
  final String filter;

  const _EmptyState({required this.filter});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            filter == 'All'
                ? 'No claims yet'
                : 'No $filter claims',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start by submitting a new claim',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}

/// Detail row widget for dialog
class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
