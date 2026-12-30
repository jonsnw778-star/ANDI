# ANDI Marketplace – Feature Requirements

## 1. Account Types and Registration

ANDI should support separate registration paths for:

- **Individual seller:** A person can list personal items for sale without registering as a business or merchant.
- **Business:** Shops, companies, and other commercial activities can create business profiles.
- **Restaurant:** Restaurants can create a restaurant profile and manage multiple branches under the same business account.
- **Service provider / craftsman:** Independent professionals can list their services.
- **Delivery driver:** Drivers can apply for registration and must be reviewed before activation.
- **Legal service provider:** Lawyers and qualified legal professionals can register to offer permitted legal services, subject to verification and applicable local requirements.

## 2. Marketplace Sections

The marketplace should include:

### Products
- Products sold by registered businesses.
- Personal items listed by individual sellers.
- Product photos, descriptions, prices, availability, and seller contact or order options.

### Businesses and Restaurants
- Business profile with name, description, contact details, location, and working hours.
- Support for multiple branches under one business account.
- Each branch can have its own address, phone number, opening hours, and availability.
- Restaurant menus and item details.

### Services and Craftspeople
Support listings for professionals such as:
- Plumbers
- Electricians
- Carpenters
- Blacksmiths
- Painters
- Tilers
- Air-conditioning technicians
- Mechanics
- General maintenance technicians
- Home-based businesses, including food, sweets, sewing, perfumes, and handmade products.

Service profiles should include service descriptions, service areas, photos where relevant, and contact or booking options.

### Legal Services
- Lawyer and legal consultant profiles.
- Legal consultation and permitted document/contract services.
- Clear service descriptions and contact or appointment options.
- Verification of professional credentials where required by local law.
- ANDI must not present unverified providers as licensed legal professionals.

## 3. Delivery Drivers

- Dedicated driver registration form.
- Collect required contact and vehicle information.
- Allow applicants to submit required supporting documents.
- Keep applicants pending until reviewed by an administrator.
- Approved drivers can receive and manage delivery requests.
- Connect delivery requests to customers, merchants, and drivers.

## 4. Main Entry Points in the App

Provide clear actions such as:

- **Sell an Item** – for individual sellers.
- **Register a Business** – for shops and companies.
- **Register a Restaurant** – for restaurants with one or more branches.
- **Offer a Service** – for craftspeople and service providers.
- **Offer Legal Services** – for verified legal professionals.
- **Register as a Driver** – for delivery driver applicants.

## 5. Administration and Safety

Administrators should be able to:

- Review and approve business, restaurant, driver, service-provider, and legal-provider applications.
- Review reported listings and remove prohibited or misleading content.
- Manage marketplace categories.
- Suspend or restrict accounts that violate platform rules.
- Verify professional credentials where applicable.
- Manage restaurant branches and business profiles.

## 6. Important Product Principles

- Individual sellers must not be forced to register as merchants.
- A business account should be able to manage multiple branches.
- Driver access must require approval before activation.
- Legal-service provider claims and credentials must be handled carefully and verified where required.
- The marketplace should be designed to support expansion into major cities and capital cities.
- The initial launch location identified for the project is Al Bayda, Libya.

## 7. Implementation Note

This document describes product requirements. Before changing Flutter screens, data models, APIs, or database structure, inspect the existing ANDI project and follow its current architecture. Implement features incrementally and avoid replacing existing working code.
