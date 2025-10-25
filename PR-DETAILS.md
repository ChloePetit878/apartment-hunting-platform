## Overview

This PR introduces two smart contracts that form the foundation of a transparent rental listing platform on the Stacks blockchain. These contracts address critical issues in the rental market including bait-and-switch tactics, fraudulent listings, and opaque application processes.

## Contracts Added

### listing-verifier.clar (297 lines)

A comprehensive contract for rental listing verification and management with the following capabilities:

**Core Features:**
- Create and manage rental listings with complete property details
- Verify landlord identity and property ownership
- Track listing history including price changes and availability updates
- Calculate dynamic quality scores based on verification status and completeness
- Report and flag fraudulent listings (auto-flags after 3 reports)
- Real-time availability management to prevent bait-and-switch

**Data Structures:**
- `listings`: Complete property information with verification status
- `landlord-verification`: Landlord reputation and verification records
- `listing-history`: Price and availability change tracking
- `fraudulent-reports`: Community-driven fraud detection

**Key Functions:**
- `create-listing`: Add new rental listings with full details
- `verify-listing`: Platform verification of authentic listings
- `update-availability`: Real-time availability updates by landlords
- `update-price`: Price modifications with history tracking
- `report-fraudulent-listing`: Community fraud reporting
- `calculate-quality-score`: Dynamic scoring for listing quality

### application-streamliner.clar (411 lines)

A sophisticated contract managing the entire rental application lifecycle:

**Core Features:**
- Portable tenant profiles with verification credentials
- One-click applications to multiple properties
- Landlord review system for transparency
- Lease negotiation with documented terms
- Security deposit management with interest calculations
- Roommate matching profiles

**Data Structures:**
- `tenant-profiles`: Reusable profiles with employment and rental history
- `applications`: Application tracking with fee management
- `landlord-reviews`: Multi-dimensional landlord ratings
- `lease-negotiations`: Documented negotiation history
- `security-deposits`: Deposit tracking with interest and deductions
- `roommate-profiles`: Compatibility-based roommate matching

**Key Functions:**
- `create-tenant-profile`: Build portable tenant profiles
- `submit-application`: Apply to properties with fee limits
- `submit-landlord-review`: Rate landlords on multiple dimensions
- `initiate-lease-negotiation`: Propose custom lease terms
- `create-security-deposit`: Track deposits with interest
- `release-security-deposit`: Handle returns with itemized deductions
- `create-roommate-profile`: Find compatible roommates

## Problem Solved

**For Tenants:**
- Eliminates fake listings through blockchain verification
- Prevents bait-and-switch with real-time availability confirmation
- Provides transparency into landlord reputation
- Simplifies applications with portable profiles
- Protects security deposits with automated tracking
- Enables informed decisions through comprehensive data

**For Landlords:**
- Attracts serious, verified tenants
- Reduces screening time with complete tenant profiles
- Builds reputation through positive reviews
- Streamlines negotiations with documented terms
- Protects against fraudulent applications

## Technical Highlights

- **Clean separation**: No cross-contract dependencies, fully independent operation
- **Data integrity**: Comprehensive validation and authorization checks
- **Scalability**: Efficient data structures with nonce-based IDs
- **Transparency**: All actions tracked with timestamps
- **Security**: Owner-only functions for critical operations
- **Quality assurance**: Passes clarinet check with no syntax errors

## Testing

Both contracts have been validated with `clarinet check` and include generated test scaffolding for comprehensive unit testing.

## Impact

This platform transforms the rental market by:
1. **Eliminating fraud** through blockchain-based verification
2. **Increasing transparency** with landlord reviews and listing history
3. **Reducing friction** via portable tenant profiles
4. **Protecting deposits** with automated interest and deduction tracking
5. **Empowering tenants** with comprehensive information and negotiation tools

## Configuration

- Updated `Clarinet.toml` with both contract definitions
- Maximum application fee: 50 STX (configurable)
- Fraudulent listing threshold: 3 reports
- All timestamps use `stacks-block-height` for consistency
