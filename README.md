# Donor Donate (DODO)
Donor Donates is a comprehensive platform that simplifies and streamlines the donation process for organizations. Built with Firebase Cloud Firestore for database administration, this application provides key features:
User authentication with Firebase Authentication for secure login and signup functionality

### User Classes & Characteristics:
- Donor
    - Homepage: Browse a list of organizations accepting donations.
    - Donation form: Make donations, either in-kind and/or monetary, and provide necessary information.
    - Profile: Oversee personal information and saved addresses.
- Organization
    - Homepage: View a list of donation drives initiated by the organization.
    - CRUD Donation Drive
    - Profile: Display organization details and manage donation acceptance status.
    - Donor List: See a list of donations made by donors and manage its status
- Admin
    - Manage Organizations: Approve new organization signups and oversee all registered organizations and their activities.
    - View Donors & Donations: See all the registered users (donors) and monitor all the donations made through the platform.


### Developers (GROUP 5)
- Aguinaldo, Alexis Danielle
- Silva, Jed Alain
- Suarez, Gian Carlo
- Vaethbrueckner, Joe-Arend Thomas
- Villarosa, James Carl

### Usage Guidelines
- Sign in with valid credentials if you have already made an account.
- If you don't have an account yet, you can register either as an Indidividual or an Organization from the sign up page.
- Once done, head over to the sign in page and enter your login credentials or log in via Google sign in.
    - For individual / personal accounts, there is no need for admin approval as they can use the app freely from the get-go.
    - For Organizational accounts, they need the approval of the admin so that their profile and donation drives can be seen and accessed by other users.
- For Donors / Users:
    1. In the Homepage, a donor can see a list of organization where they can donate as long as it is accepting donations.
    2. They can check the status of their donation.
    3. A donor can also see donation drives they have affiliations with.
    4. They can oversee their account profile.
- For Organizations:
    1. In the Homepage, they can view their donation drives.
    2. Organization can also view the Donors associated with their donation drives
    3. They can also view their account profile.
- For Admin:
    1. An admin can see newly created account/s (organization) that is/are pending for approval.
    2. They can oversee all registered organization
    3. Admin can also see all donors and donations.

### How to Run
To run this project, you need to have flutter in your device.
- Open a phone emulator to experience the app or connect your phone to your laptop to get the apk of the app.
- After ensuring that you have started an emulator. Go to the directory of the project and type the following in the terminal:

```bash
  flutter pub get
  flutter run
```
- After that you should be able to run the app.
