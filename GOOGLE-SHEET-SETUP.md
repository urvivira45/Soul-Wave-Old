# The Soul Wave sheet: 10 minutes, start to finish

Three sheets, filled by the website:

| Sheet | What lands in it |
|---|---|
| **Log** | every email the site sends, every failure, every WhatsApp you mark as sent |
| **People** | everyone who has given you an email or a number, and whether they have bought |
| **Summary** | counts, built from the other two |

---

## Step 1. Make the sheet

1. Go to **sheets.new**
2. Name it **Soul Wave** (top left)

Nothing else. The script makes the tabs and the headings.

## Step 2. Paste the script

1. In the sheet: **Extensions → Apps Script**
2. Delete whatever is in the editor
3. Paste all of this:

```javascript
/**
 * Soul Wave: receives one row at a time from soulwave.co.in
 * and files it in the right sheet.
 */

// Paste the token from WordPress Settings > General here, between the quotes.
var TOKEN = 'PASTE_TOKEN_HERE';

var HEADERS = {
  log: ['When', 'Channel', 'Message', 'To', 'Status', 'Subject', 'Note'],
  people: ['First seen', 'Name', 'Email', 'Phone', 'Source', 'Has ordered', 'Orders', 'Spent']
};

function doPost(e) {
  try {
    var d = JSON.parse(e.postData.contents);

    if (TOKEN !== 'PASTE_TOKEN_HERE' && d.token !== TOKEN) {
      return ok({ ignored: 'bad token' });
    }

    if (d.sheet === 'people') { return ok(upsertPerson(d)); }
    return ok(appendLog(d));

  } catch (err) {
    return ok({ error: String(err) });
  }
}

function ok(obj) {
  return ContentService.createTextOutput(JSON.stringify(obj))
    .setMimeType(ContentService.MimeType.JSON);
}

function sheet(name) {
  var ss = SpreadsheetApp.getActiveSpreadsheet();
  var sh = ss.getSheetByName(name);
  if (!sh) {
    sh = ss.insertSheet(name);
    sh.appendRow(HEADERS[name]);
    sh.getRange(1, 1, 1, HEADERS[name].length)
      .setFontWeight('bold').setBackground('#EEF9F9');
    sh.setFrozenRows(1);
  }
  return sh;
}

function appendLog(d) {
  var sh = sheet('log');
  sh.appendRow([
    d.when || new Date(),
    d.channel || '',
    d.message || '',
    d.to || '',
    d.status || '',
    d.subject || '',
    d.note || ''
  ]);

  // Colour the row so a failure is impossible to miss.
  var r = sh.getRange(sh.getLastRow(), 1, 1, HEADERS.log.length);
  if (String(d.status).toUpperCase().indexOf('FAIL') === 0) {
    r.setBackground('#FCE8E6');          // red, something went wrong
  } else if (d.channel === 'WhatsApp') {
    r.setBackground('#E6F4EA');          // green, you sent it by hand
  } else {
    r.setBackground('#FFFFFF');          // white, the site sent it
  }
  return { logged: true };
}

function upsertPerson(d) {
  var sh = sheet('people');
  var email = String(d.email || '').toLowerCase();
  var phone = String(d.phone || '');

  // One row per person: find them by email, or by phone if there is no email.
  var rows = sh.getDataRange().getValues();
  var found = 0;
  for (var i = 1; i < rows.length; i++) {
    var sameEmail = email && String(rows[i][2]).toLowerCase() === email;
    var samePhone = !email && phone && String(rows[i][3]) === phone;
    if (sameEmail || samePhone) { found = i + 1; break; }
  }

  var row = [
    found ? rows[found - 1][0] : (d.when || new Date()),  // keep the first-seen date
    d.name || (found ? rows[found - 1][1] : ''),
    d.email || (found ? rows[found - 1][2] : ''),
    d.phone || (found ? rows[found - 1][3] : ''),
    found ? rows[found - 1][4] : (d.source || ''),        // keep where they came from
    d.ordered || 'no',
    d.orders || 0,
    d.spent || 0
  ];

  if (found) {
    sh.getRange(found, 1, 1, row.length).setValues([row]);
  } else {
    sh.appendRow(row);
    found = sh.getLastRow();
  }

  // Green once they have bought, so the list reads at a glance.
  sh.getRange(found, 1, 1, row.length)
    .setBackground(row[5] === 'yes' ? '#E6F4EA' : '#FFFFFF');

  return { person: found };
}
```

4. Click **Save** (the disk icon)

## Step 3. Publish it

1. Top right: **Deploy → New deployment**
2. Click the gear beside "Select type" and choose **Web app**
3. Fill in:
   - **Description:** Soul Wave
   - **Execute as:** Me
   - **Who has access:** **Anyone** *(this matters, your website is not a Google user)*
4. **Deploy**
5. Google asks you to authorise. Click through: **Advanced → Go to Soul Wave (unsafe) → Allow**. It says unsafe because the script is yours and unpublished, which is correct.
6. Copy the **Web app URL**. It looks like
   `https://script.google.com/macros/s/AKfy..../exec`

## Step 4. Tell WordPress

1. Go to **soulwave.co.in/wp-admin/options-general.php**
2. Paste the URL into **Google Sheet web app URL**
3. Save

Done. The next email the site sends appears in the sheet within a few seconds.

---

## What the colours mean

| Colour | Meaning |
|---|---|
| white | the website sent it by itself |
| green | you sent it by hand on WhatsApp, or that person has bought |
| red | **it failed.** Something needs looking at |

## How to use it

- **Who has not bought yet:** sort the People sheet by "Has ordered"
- **Who is worth writing to:** sort by "Spent"
- **Is anything broken:** filter the Log sheet for red

## If nothing appears

1. Is the URL in WordPress Settings, and does it end in `/exec`?
2. Was "Who has access" set to **Anyone**?
3. After editing the script you must **Deploy → New deployment** again. Saving alone does not publish the change.
