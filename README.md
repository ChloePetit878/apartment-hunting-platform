# Apartment Hunting Platform

A transparent rental listing platform eliminating bait-and-switch tactics and fake listings through blockchain-based verification and accountability.

## Overview

The Apartment Hunting Platform is a decentralized solution designed to bring transparency and trust to the rental market. By leveraging blockchain technology, this platform ensures that rental listings are verified, accurate, and accountable, protecting tenants from fraudulent practices and empowering them with comprehensive information.

## Problem Statement

The current rental market suffers from:
- **Bait-and-switch tactics**: Advertised units that are suddenly "unavailable" when prospective tenants arrive
- **Fake listings**: Fraudulent postings by scammers impersonating landlords
- **Misleading information**: Inaccurate photos, descriptions, and pricing
- **Lack of transparency**: Hidden fees, application processes, and landlord history
- **Difficult application process**: Submitting the same documents repeatedly to multiple landlords
- **No landlord accountability**: Tenants have no visibility into landlord reputation or property history

## Solution

This platform provides:

### 1. **Verified Rental Listings**
- Property ownership verification through blockchain records
- Landlord identity confirmation preventing impersonation
- Real-time unit availability with landlord confirmation
- Photo and description validation with accountability
- Comprehensive unit information upfront (square footage, amenities, pet policies, utilities, lease terms)
- Price history and market comparisons for fair rent assessment
- Listing quality scores based on completeness, response times, and feedback
- Rapid removal of fraudulent or misleading listings

### 2. **Streamlined Application Process**
- Portable tenant profiles with employment verification, references, and rental history
- One-click applications to multiple properties
- Application fee transparency with limits and refunds for already-rented units
- Tenant reviews of landlords and properties for transparency
- Lease negotiation tools with documented terms and counteroffers
- Roommate matching services with compatibility assessments
- Security deposit management with interest calculations and dispute resolution
- Lease compliance checklists and move-in/move-out documentation

## Smart Contracts

### listing-verifier
Handles rental listing verification, validation, and quality assessment. This contract ensures all listings meet platform standards and maintains real-time availability status.

### application-streamliner
Manages tenant profiles, application processes, landlord reviews, and lease negotiations. This contract creates a seamless experience for tenants while providing transparency and accountability.

## Key Features

- **Blockchain-based verification**: Immutable records of property ownership and listing history
- **Real-time availability**: Prevents bait-and-switch by requiring landlord confirmation
- **Tenant empowerment**: Reviews, market data, and negotiation tools
- **Fraud prevention**: Identity verification and rapid removal of bad actors
- **Portable profiles**: Apply to multiple properties with one click
- **Fair fees**: Transparent application fees with refund policies
- **Roommate matching**: Find compatible housing partners
- **Security deposit protection**: Automated calculations and dispute resolution

## Benefits

**For Tenants:**
- Confidence that listings are legitimate and available
- Access to comprehensive property and landlord information
- Simplified application process
- Protection from scams and unfair practices
- Ability to make informed decisions

**For Landlords:**
- Access to verified, serious tenants
- Reduced screening time with portable tenant profiles
- Reputation building through positive reviews
- Streamlined lease negotiation process
- Protection from fraudulent applicants

## Getting Started

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Basic understanding of Clarity smart contracts

### Installation

```bash
# Clone the repository
git clone https://github.com/ChloePetit878/apartment-hunting-platform.git

# Navigate to project directory
cd apartment-hunting-platform

# Check contract syntax
clarinet check

# Run tests
npm test
```

### Development

```bash
# Create a new contract
clarinet contract new <contract-name>

# Test contracts locally
clarinet console

# Deploy contracts
clarinet deploy
```

## Architecture

The platform uses two primary smart contracts:

1. **listing-verifier**: Manages the verification pipeline for rental listings, ensuring authenticity and quality
2. **application-streamliner**: Handles tenant-side operations including profiles, applications, and reviews

Both contracts work independently to maintain separation of concerns while providing a cohesive user experience.

## Contributing

Contributions are welcome! Please ensure all contracts pass `clarinet check` before submitting pull requests.

## License

MIT License

## Contact

For questions or support, please open an issue on GitHub.

---

**Built with Clarity on Stacks blockchain**
