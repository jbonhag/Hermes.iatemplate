# Hermes iA Writer Template

An iA Writer export template that applies Hermes RFC styling to your markdown documents.

## Structure

The template uses iA Writer's bundle format:

```
Hermes.iatemplate/
├── Contents/
│   ├── Info.plist              # Template metadata
│   └── Resources/
│       ├── document.html       # Main HTML template
│       └── style.css           # Hermes styling
├── install.sh                  # Installation script
└── README.md                   # This file
```

## Installation

### Automatic Installation

```bash
cd docs/Hermes.iatemplate
chmod +x install.sh
./install.sh
```

### Manual Installation

Copy the template folder to iA Writer's Templates directory:

```bash
cp -r docs/Hermes.iatemplate ~/Library/Containers/pro.writer.mac/Data/Library/Application\ Support/iA\ Writer/Templates/
```

Then restart iA Writer.

## Usage

1. **Write your RFC in markdown** (any markdown file)
2. **Export with Hermes styling:**
   - File → Export → PDF (or HTML)
   - In the template dropdown, select **"Hermes"**
   - Click Export

## Features

- **Arial 11pt** body text (matches Hermes)
- **Proper heading hierarchy**:
  - H1: 18pt, bold, with bottom border
  - H2: 16pt, bold (matches Hermes section headings)
  - H3: 14pt, bold
- **Courier New** for code blocks with gray background
- **Clean table styling** with borders and alternating rows
- **Print-friendly** styles

## Verification

After installation, you should see "Hermes" alongside other templates like "Zed-Light" in the export template dropdown.

## Troubleshooting

### Template doesn't appear

1. Verify installation location:
   ```bash
   ls ~/Library/Containers/pro.writer.mac/Data/Library/Application\ Support/iA\ Writer/Templates/
   ```

2. Check structure:
   ```bash
   ls ~/Library/Containers/pro.writer.mac/Data/Library/Application\ Support/iA\ Writer/Templates/Hermes.iatemplate/Contents/
   # Should show: Info.plist and Resources/
   ```

3. Completely restart iA Writer:
   ```bash
   killall "iA Writer" && open -a "iA Writer"
   ```

### Template shows but doesn't apply styling

- Check that `style.css` exists in `Contents/Resources/`
- Verify `document.html` exists in `Contents/Resources/`
- Try exporting to HTML first to see raw styling

## Resources

- [iA Writer Templates Documentation](https://ia.net/writer/support/general/custom-templates)
- [Hermes](https://hermes.hashicorp.services)
