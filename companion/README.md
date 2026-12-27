# Printer test (H2C)

This small program shows what an H2C reports on your home network. It is the first step toward changing a print while it runs.

> 🔵 **Note:** The program **only reads**. It sends no commands that control the printer.

> 🟠 **Check this:** It has run only against a simulated printer. Nothing here is confirmed on a real H2C.

## 🟦 Before you start

You need:

- Python 3.10 or later. Nothing else to install.
- The printer in **LAN-only mode** with **Developer Mode** on.
- The printer's **IP address**, **serial number** and **access code**.

> 🔴 **Warning:** Developer Mode disconnects Bambu Cloud. Any person on your network who has the access code can control the printer. Turn it off when you do not need it.

## 🟦 Run it

From the project folder:

```bash
python companion/probe.py --host <IP address> --serial <serial number> --save reports.jsonl
```

The program asks for the access code. It does not show what you type. Press **Ctrl+C** to stop.

| Option | What it does |
|---|---|
| `--save FILE` | Saves the reports. The access code, serial number and other identifiers are removed. |
| `--ask-full-status` | Asks the printer to send all its values one time. |
| `--count N` | Stops after N reports. |

> 🟠 **Check this:** Read a saved file before you share it. The program removes only the identifiers that it knows about.

## 🟦 The certificate check

The first time, the program remembers the printer's certificate in `~/.gcode-companion/printers.json`. After that, it stops if the certificate is different. It stops **before** it sends the access code.

A different certificate can mean that another device pretends to be your printer. If you know that the printer changed (for example, after a firmware update), delete its entry from the file.

## 🟦 If it does not work

| Message | What to do |
|---|---|
| `check the access code` | Read the code on the printer again. |
| `no reply from the printer` | Check the IP address, and that both devices are on the same network. |
| `different certificate` | Read **The certificate check** above. |

## 🟦 Send us your results

Do you have an H2C? Your results help to build the printer control.

1. Get the `experimental` branch: `git clone -b experimental https://github.com/little-did-I-know/Gcode.git`. You can also select the branch on GitHub and use **Code → Download ZIP**.
2. Run the test during a print, with `--ask-full-status --save reports.jsonl`.
3. Open `reports.jsonl` in a text editor. Remove anything that you do not want to share.
4. Open a **Printer test report** issue on GitHub.

> 🔴 **Warning:** A GitHub issue is public. **Never** put your access code in it.

> 🟠 **Check this:** The `experimental` branch changes often and can be broken. Use the `main` branch for normal work.

## 🟦 Tests

```bash
python -m unittest discover -s companion/tests
```
