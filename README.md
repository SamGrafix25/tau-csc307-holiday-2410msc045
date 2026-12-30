# TAU-CSC 307 Holiday Practical Assignment

**Name:** OSHUNLEYE SAMUEL OGHENEYOMA
**Matric no.:** 24/10MSC045
**Flutter version:** 3.47.9

## App 1: Student Digital ID and Profile Card

A profile screen styled as a student ID card on a lanyard.

### Features
- Tap the card to flip it
- Bio, skills and contact list (tap to copy)
- Light and dark mode

### Screenshots

![Front](app1_profile_card/screenshots/home.png)
![Back](app1_profile_card/screenshots/flippedhome.png)
![Light mode](app1_profile_card/screenshots/lightmode.png)
![Phone view](app1_profile_card/screenshots/mobile.png)

### How to run

    cd app1_profile_card
    flutter pub get
    flutter run

## App 2: Smart Unit and CGPA Calculator

Converts units and calculates CGPA.

### Features
- Length, weight and temperature conversion
- Swap units and copy results
- Add and remove courses, with input validation
- CGPA, class of degree, total units and grade points
- Unit tests for the calculations

### Screenshots

![Converter](app2_unit_converter/screenshots/converter_mobile.png)
![CGPA](app2_unit_converter/screenshots/cgpa.png)
![Validation](app2_unit_converter/screenshots/validation.png)
![Categories](app2_unit_converter/screenshots/categories.png)

### How to run

    cd app2_unit_converter
    flutter pub get
    flutter run

## App 3: Expense and Budget Tracker

A tracker for recording income and expenses in naira.

### Features
- Summary of balance, income and expenses
- Percentage of income spent
- Spending breakdown by category
- Add transactions with a category and date
- Filter by income, expense or category
- Swipe to delete, with Undo
- Light and dark mode

### Screenshots

**Home**

![Home](app3_expense_tracker/screenshots/home.png)

**Add transaction**

![Add income](app3_expense_tracker/screenshots/addincome.png)
![Add expense](app3_expense_tracker/screenshots/addexpense.png)

**Swipe to delete**

![Swipe to delete](app3_expense_tracker/screenshots/swipe_delete.png)

### How to run

    cd app3_expense_tracker
    flutter pub get
    flutter run

## App 4: Notes & Tasks

A sticky-note board for managing notes and tasks.

### Features
- Add, edit and delete entries, with Undo
- Real-time search
- All, Notes and Tasks filters
- Task deadlines with overdue alerts
- Progress bar for completed tasks
- Data saved with `shared_preferences`

### Screenshots

**Home**

![Home](app4_notes_app/screenshots/home.png)

**New note**

![New note](app4_notes_app/screenshots/noteditor.png)

**New task**

![New task](app4_notes_app/screenshots/taskeditor.png)

### How to run

    cd app4_notes_app
    flutter pub get
    flutter run
