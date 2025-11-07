# Healthcare Price Transparency

A blockchain-based medical cost comparison platform built on the Stacks blockchain using Clarity smart contracts. This system aggregates procedure prices across providers, enables insurance coverage comparisons, and empowers patients to make informed healthcare decisions through transparent pricing.

## Overview

The Healthcare Price Transparency platform provides a decentralized solution for medical procedure pricing information, addressing the critical need for cost visibility in healthcare. By leveraging blockchain technology, this system ensures accurate price information, prevents manipulation, and enables patients to compare costs across providers and insurance plans.

## Features

### Core Functionality

- **Procedure Price Aggregation**: Collect and store pricing for medical procedures from multiple providers
- **Provider Cost Comparison**: Compare procedure costs across hospitals, clinics, and healthcare facilities
- **Insurance Coverage Display**: Show estimated insurance coverage and patient responsibility
- **Cost Estimation**: Calculate total expected costs including deductibles and co-payments
- **Price History Tracking**: Monitor pricing trends over time
- **Informed Decision-Making**: Enable patients to choose cost-effective healthcare options

### Key Benefits

- **Transparency**: Clear visibility into medical procedure costs before treatment
- **Immutability**: Blockchain ensures pricing data cannot be altered retroactively
- **Comparability**: Side-by-side comparisons across providers and insurance plans
- **Accessibility**: 24/7 access to pricing information for all patients
- **Trust**: Cryptographically secured pricing data prevents manipulation
- **Empowerment**: Patients make informed financial decisions about healthcare

## Architecture

### Smart Contract: price-transparency-manager

The core smart contract manages all pricing operations including:

- Medical procedure price registration and updates
- Provider-specific pricing storage
- Insurance coverage data management
- Cost estimate calculations
- Historical pricing records
- Price comparison queries

## Technical Stack

- **Blockchain**: Stacks
- **Smart Contract Language**: Clarity
- **Development Framework**: Clarinet
- **Testing**: Vitest

## Getting Started

### Prerequisites

- Node.js (v14 or higher)
- Clarinet CLI
- Stacks wallet for deployment

### Installation

```bash
# Clone the repository
git clone https://github.com/dmojisola848/Healthcare-price-transparency.git

# Navigate to project directory
cd Healthcare-price-transparency

# Install dependencies
npm install
```

### Development

```bash
# Check contract syntax
clarinet check

# Run tests
npm test

# Start local development environment
clarinet integrate
```

## Contract Usage

### Adding Procedure Pricing

```clarity
(contract-call? .price-transparency-manager add-procedure-price 
  provider-id 
  procedure-code 
  base-price 
  description)
```

### Comparing Provider Costs

```clarity
(contract-call? .price-transparency-manager compare-providers 
  procedure-code 
  provider-list)
```

### Calculating Cost Estimate

```clarity
(contract-call? .price-transparency-manager calculate-patient-cost 
  procedure-code 
  provider-id 
  insurance-plan)
```

### Displaying Insurance Coverage

```clarity
(contract-call? .price-transparency-manager get-coverage-details 
  procedure-code 
  insurance-plan)
```

### Querying Price History

```clarity
(contract-call? .price-transparency-manager get-price-history 
  provider-id 
  procedure-code)
```

## Use Cases

### For Patients
- Compare procedure costs across providers
- Estimate out-of-pocket expenses
- Choose cost-effective providers
- Plan healthcare budgets
- Verify insurance coverage
- Access transparent pricing

### For Healthcare Providers
- Publish competitive pricing
- Demonstrate cost transparency
- Attract price-conscious patients
- Meet regulatory requirements
- Track pricing history
- Compare market rates

### For Insurance Companies
- Display coverage information
- Calculate patient responsibility
- Provide cost estimates
- Facilitate network comparisons
- Support benefit design
- Enable transparency compliance

### For Employers
- Help employees make informed choices
- Manage healthcare costs
- Select cost-effective providers
- Support high-deductible health plans
- Provide decision support tools
- Track spending patterns

### For Regulators
- Monitor pricing transparency compliance
- Analyze market pricing trends
- Identify pricing disparities
- Ensure consumer protection
- Enforce disclosure requirements
- Generate compliance reports

## Common Medical Procedures

### Diagnostic Services
- MRI scans
- CT scans
- X-rays
- Ultrasounds
- Blood tests
- Genetic testing

### Surgical Procedures
- Joint replacements
- Cardiac procedures
- Cataract surgery
- Hernia repair
- Appendectomy
- Cesarean section

### Outpatient Services
- Primary care visits
- Specialist consultations
- Physical therapy
- Emergency room visits
- Urgent care
- Mental health services

### Preventive Care
- Annual checkups
- Vaccinations
- Screening tests
- Wellness exams
- Preventive screenings

## Security Considerations

- Provider verification for price submissions
- Authorization controls for data updates
- Immutable historical records
- Patient privacy protection
- Compliance with HIPAA regulations
- Audit trail for all price changes

## Data Privacy

The system protects sensitive information while providing transparency:
- No patient-specific medical data stored
- Aggregate pricing only
- Provider identifiers pseudonymized when necessary
- Insurance details kept confidential
- Compliance with healthcare privacy laws
- De-identified data for analysis

## Price Data Management

### Adding New Procedures

```clarity
(contract-call? .price-transparency-manager register-procedure 
  procedure-code 
  procedure-name 
  category)
```

### Updating Prices

```clarity
(contract-call? .price-transparency-manager update-price 
  provider-id 
  procedure-code 
  new-price)
```

### Setting Insurance Coverage

```clarity
(contract-call? .price-transparency-manager set-coverage 
  insurance-plan 
  procedure-code 
  coverage-percentage)
```

## Cost Estimation Formula

**Total Patient Cost = Base Price - Insurance Coverage + Deductible + Co-payment**

- **Base Price**: Provider's listed procedure cost
- **Insurance Coverage**: Percentage covered by insurance plan
- **Deductible**: Patient's annual deductible responsibility
- **Co-payment**: Fixed fee per procedure visit

## Future Enhancements

- Integration with electronic health records (EHR)
- Real-time insurance eligibility verification
- Quality metrics alongside pricing
- Patient satisfaction ratings
- Bundle pricing for related procedures
- Negotiation tools for self-pay patients
- Mobile application for on-the-go access
- AI-powered cost prediction models
- Telemedicine pricing integration

## Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch
3. Write tests for new functionality
4. Ensure all tests pass
5. Submit a pull request with clear description

## Testing

The project includes comprehensive test coverage:

```bash
# Run all tests
npm test

# Run specific test file
npm test price-transparency-manager.test.ts

# Check contract syntax
clarinet check
```

## Deployment

### Testnet Deployment

```bash
# Configure testnet settings
clarinet deploy --testnet

# Verify deployment
clarinet console --testnet
```

### Mainnet Deployment

```bash
# Configure mainnet settings
clarinet deploy --mainnet
```

## Regulatory Compliance

The platform supports compliance with:
- **Hospital Price Transparency Rule**: CMS requirements for hospital pricing disclosure
- **Transparency in Coverage Rule**: Health plan cost-sharing disclosure
- **No Surprises Act**: Protection against unexpected medical bills
- **State-level price transparency laws**: Various state requirements

## Analytics and Insights

The platform provides valuable data including:
- Average procedure costs by provider
- Geographic price variations
- Insurance coverage patterns
- Price trends over time
- Cost-effectiveness rankings
- Provider competitiveness analysis

## License

MIT License - see LICENSE file for details

## Support

For questions or issues:
- Open an issue on GitHub
- Contact the development team
- Check documentation at [project wiki]

## Acknowledgments

Built with Clarity on the Stacks blockchain, enabling Bitcoin-secured smart contracts for real-world healthcare price transparency that empowers patients with information needed to make cost-effective medical decisions.

---

**Note**: This is a demonstration project. For production use, ensure compliance with HIPAA, state healthcare laws, and price transparency regulations. Implement proper provider verification, conduct security audits, and coordinate with healthcare organizations and insurance companies. Pricing data should be validated and regularly updated to ensure accuracy.
