# Donor Donate (DODO)
Donor Donates is a comprehensive platform that simplifies and streamlines the donation process for organizations. Built with Firebase Cloud Firestore for database administration, this application provides key features:
User authentication with Firebase Authentication for secure login and signup functionality
- Donor's View
    - Homepage: Browse a list of organizations accepting donations.
    - Donation form: provide their information and item(s) (cash) that they want to donate.
    - Profile: Oversee personal information and saved addresses.
- Organization's View
    - Homepage: view a list of donation drives orchestrated by the organization.
    - CRUD Donation Drive
    - Profile: Display organization details and manage donation acceptance status.
    - Donor List: See donation made by donors and manage it's status
- Admin's View
    - Manage Organizations: Approve new organization signups and oversee all registered organizations and their activities.
    - View Donations: Monitor all donations made through the platform.


### Developers (GROUP 5)
- Aguinaldo, Alexis Danielle
- Silva, Jed Alain
- Suarez, Gian Carlo
- Vaethbrueckner, Joe-Arend Thomas
- Villarosa, James Carl

### Usage Guidelines
- Sign in with valid credentials if you have already made an account.
- If you don't have account yet, you can register either as an 
    - Once done, click the "Sign in" button to and explore the website.
- If you don't have an account
    - Click the "Sign up" button and fill up the required fields.
    - double check your input and click "Create Account" Button
- For Donor:
    1. In the Homepage, a donor can see list of organization where they can donate as long as it is open for accepting donation.
    2. They can check the status of their donation.
    3. Donor can also see donation drives they have affiliated with.
    4. They can oversee their account profile.
- For organization
    1. In the Homepage, they can view their donation drives.
    2. Organization can also view the Donors associated with their donation drives
    3. They can also view their account.
- For Admin
    1. Admin can see newly created accounts that is waiting for their approval.
    2. They can oversee all registered organization
    3. Admin can also see all donors and donations.

### How to Run
To run this project, you need to have flutter in your device.
- Open an phone emulator to experience the app or connect your phone to your laptop to get the apk of the app.
- After ensuring that you have started an emulator. Go to the directory of the project and type the following in the terminal:

```bash
  flutter pub get
  flutter run
```
- After that you should be able to use the app without problem.