## flip-to-hebrew

Someone asked me if there is a tool for Mac to flip written English text to Hebrew if they forgot to switch the keyboard from English to Hebrew before writing something.

Back in the Microsoft Windows days there was a tool by the name of [הפוך על הפוך](http://www.freeware.co.il/hebrew/) but I haven't been able to find a Mac version of it, and that person wanted the same experience on the Mac: to be able to flip the gibberish text to Hebrew with a shortcut.

So I've created this simple AppleScript for them, which can be installed quickly as a Quick Action (Service) on your Mac, and you can also assign a shortcut key to it.

v1.1 - Added support for Hebrew to English and English to Hebrew flip

v1.2 - Works without a selection: if text is selected only the selection is flipped, otherwise all the text in the focused text box is flipped

v1.3 - After flipping, the keyboard language switches to match the flipped text

### Installation instructions

Download the Automator package from [here](https://github.com/israelio/flip-to-hebrew/raw/master/bin/flipToHebrew.zip)

Open the zip, double-click the Automator package (flipToHebrew.workflow) and choose to install it.

![Install the workflow](doc/install.png "Install the workflow")

In order to assign a shortcut, open System Settings, choose Keyboard, click Keyboard Shortcuts…, choose Services on the left menu, and under General on the right choose flipToHebrew and double-click its key combination to assign a shortcut of your choice.

![Assign a shortcut](doc/shortcut.png "Assign a shortcut")

### Permissions

The Quick Action copies and pastes the text for you by sending keystrokes, so you need to allow it once: open System Settings → Privacy & Security → **Device Control and Data Access** (called **Accessibility** on older macOS versions) and turn on **WorkflowServiceRunner.xpc**. macOS adds it to the list the first time the Quick Action tries to send keystrokes. Without it you will get the error "Automator Workflow Runner (WorkflowServiceRunner, flipToHebrew) is not allowed to send keystrokes".

### Known limitation

The shortcut does nothing in WhatsApp. The flip script itself works there, but WhatsApp does not seem to pass Services keyboard shortcuts to Quick Actions.
