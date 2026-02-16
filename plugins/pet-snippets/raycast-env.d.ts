/// <reference types="@raycast/api">

/* 🚧 🚧 🚧
 * This file is auto-generated from the extension's manifest.
 * Do not modify manually. Instead, update the `package.json` file.
 * 🚧 🚧 🚧 */

/* eslint-disable @typescript-eslint/ban-types */

type ExtensionPreferences = {
  /** Snippet Source - Choose how snippets are loaded */
  "sourceMode": "pet-cli" | "snippet-file",
  /** Pet Config File Path - Used only in Pet CLI mode */
  "petConfigPath"?: string,
  /** Pet Binary Path - Optional absolute path to pet binary (useful when GUI PATH is limited) */
  "petBinaryPath"?: string,
  /** Pet Snippet File Path - Used only in Snippet File mode */
  "snippetFilePath"?: string,
  /** Default Action - Set the first action shown for each snippet */
  "defaultAction": "copy" | "paste",
  /** Command Display - Choose how command text is shown in list results */
  "commandDisplay": "detail" | "title-only" | "subtitle",
  /** Last Used Display - Show or hide usage time in list accessories */
  "lastUsedDisplay": "off" | "relative" | "absolute"
}

/** Preferences accessible in all the extension's commands */
declare type Preferences = ExtensionPreferences

declare namespace Preferences {
  /** Preferences accessible in the `index` command */
  export type Index = ExtensionPreferences & {}
}

declare namespace Arguments {
  /** Arguments passed to the `index` command */
  export type Index = {}
}

