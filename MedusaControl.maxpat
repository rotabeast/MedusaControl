{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 6,
      "revision": 0,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      100,
      100,
      1200,
      800
    ],
    "openinpresentation": 1,
    "devicewidth": 920,
    "openrect": [
      0,
      0,
      920,
      170
    ],
    "default_fontsize": 12,
    "default_fontname": "Arial",
    "gridsize": [
      15,
      15
    ],
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            30,
            30,
            50,
            22
          ],
          "text": "midiin"
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 6,
          "outlettype": [
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            95,
            630,
            310,
            22
          ],
          "text": "route ctlout noteon noteoff bend touch"
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            420,
            630,
            48,
            22
          ],
          "text": "ctlout"
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            483,
            630,
            52,
            22
          ],
          "text": "noteout"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            550,
            630,
            55,
            22
          ],
          "text": "bendout"
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            620,
            630,
            58,
            22
          ],
          "text": "touchout"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            693,
            630,
            55,
            22
          ],
          "text": "midiout"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            ""
          ],
          "patching_rect": [
            30,
            50,
            190,
            22
          ],
          "text": "js medusa-midi-monitor.js"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            235,
            50,
            80,
            22
          ],
          "text": "speedlim 50"
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            330,
            50,
            80,
            22
          ],
          "text": "speedlim 50"
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            425,
            50,
            80,
            22
          ],
          "text": "speedlim 50"
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 8,
          "outlettype": [
            "int",
            "",
            "int",
            "int",
            "int",
            "",
            "int",
            "float"
          ],
          "patching_rect": [
            520,
            50,
            65,
            22
          ],
          "text": "transport"
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            600,
            50,
            210,
            22
          ],
          "text": "metro 16n @quantize 16n @active 0"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            825,
            50,
            36,
            22
          ],
          "text": "gate"
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            ""
          ],
          "patching_rect": [
            200,
            120,
            195,
            22
          ],
          "text": "js medusa-sequencer-engine.js"
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 8,
          "outlettype": [
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            410,
            120,
            460,
            22
          ],
          "text": "route position playing channel length mode swing patternJSON"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            200,
            180,
            122,
            122
          ],
          "varname": "seq_grid",
          "filename": "medusa-grid-ui.js",
          "jsarguments": "",
          "presentation": 1,
          "presentation_rect": [
            5,
            32,
            120,
            120
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            ""
          ],
          "patching_rect": [
            600,
            120,
            175,
            22
          ],
          "text": "js medusa-param-editor.js"
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            600,
            200,
            185,
            22
          ],
          "text": "js medusa-pattern-storage.js"
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 7,
          "outlettype": [
            "",
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            800,
            200,
            380,
            22
          ],
          "text": "route saved loaded empty error slotStatus currentSlot"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 4,
          "outlettype": [
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            30,
            700,
            310,
            22
          ],
          "text": "dict medusa_cc_map @import_json medusa-cc-map.json"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 4,
          "outlettype": [
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            355,
            700,
            300,
            22
          ],
          "text": "dict medusa_scales @import_json medusa-scales.json"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 4,
          "outlettype": [
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            670,
            700,
            126,
            22
          ],
          "text": "dict medusa_patterns"
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            125,
            14
          ],
          "text": "MEDUSA CONTROL",
          "fontsize": 11,
          "presentation": 1,
          "presentation_rect": [
            5,
            1,
            125,
            14
          ],
          "textcolor": [
            0.9,
            0.9,
            0.9,
            1
          ],
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            16,
            10
          ],
          "text": "CH",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            131,
            3,
            16,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "live.menu",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            "float"
          ],
          "patching_rect": [
            500,
            30,
            80,
            22
          ],
          "varname": "midi_channel",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "MIDI Channel",
              "parameter_shortname": "CH",
              "parameter_type": 2,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 0,
              "parameter_enum": [
                "1",
                "2",
                "3",
                "4",
                "5",
                "6",
                "7",
                "8",
                "9",
                "10",
                "11",
                "12",
                "13",
                "14",
                "15",
                "16"
              ]
            }
          },
          "presentation": 1,
          "presentation_rect": [
            147,
            2,
            36,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            595,
            30,
            32,
            22
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            642,
            30,
            100,
            22
          ],
          "text": "prepend channel"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            30,
            10
          ],
          "text": "Swing",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            135,
            17,
            30,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "live.numbox",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "float"
          ],
          "patching_rect": [
            500,
            70,
            44,
            22
          ],
          "varname": "swing",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Swing",
              "parameter_shortname": "Sw",
              "parameter_type": 0,
              "parameter_mmax": 75,
              "parameter_mmin": 25,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 1,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                50
              ]
            }
          },
          "presentation": 1,
          "presentation_rect": [
            165,
            16,
            28,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            559,
            70,
            90,
            22
          ],
          "text": "prepend swing"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            30,
            10
          ],
          "text": "Drone",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            200,
            17,
            30,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "live.toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            664,
            70,
            30,
            22
          ],
          "varname": "drone_mode",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Drone",
              "parameter_shortname": "Drone",
              "parameter_type": 0,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 2
            }
          },
          "presentation": 1,
          "presentation_rect": [
            232,
            16,
            14,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            709,
            70,
            88,
            22
          ],
          "text": "prepend drone"
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            32,
            10
          ],
          "text": "P-Lock",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            252,
            17,
            32,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "live.toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            812,
            70,
            30,
            22
          ],
          "varname": "plock_record",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "P-Lock Rec",
              "parameter_shortname": "PLock",
              "parameter_type": 0,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 3
            }
          },
          "presentation": 1,
          "presentation_rect": [
            285,
            16,
            14,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            857,
            70,
            148,
            22
          ],
          "text": "prepend paramLockRecord"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            18,
            10
          ],
          "text": "Pat",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            320,
            17,
            18,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "live.menu",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            "float"
          ],
          "patching_rect": [
            1020,
            70,
            80,
            22
          ],
          "varname": "pattern_slot",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pattern",
              "parameter_shortname": "Pat",
              "parameter_type": 2,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 4,
              "parameter_enum": [
                "1",
                "2",
                "3",
                "4",
                "5",
                "6",
                "7",
                "8",
                "9",
                "10",
                "11",
                "12",
                "13",
                "14",
                "15",
                "16"
              ]
            }
          },
          "presentation": 1,
          "presentation_rect": [
            338,
            16,
            36,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            30,
            110,
            114,
            22
          ],
          "text": "prepend selectSlot"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "live.button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            159,
            110,
            20,
            22
          ],
          "varname": "save_btn",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Save",
              "parameter_shortname": "Save",
              "parameter_type": 0,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 5
            }
          },
          "presentation": 1,
          "presentation_rect": [
            380,
            16,
            14,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            12,
            10
          ],
          "text": "Sv",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            395,
            17,
            12,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            194,
            110,
            28,
            22
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            237,
            110,
            100,
            22
          ],
          "text": "getPatternJSON"
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            352,
            110,
            126,
            22
          ],
          "text": "prepend saveCurrent"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "live.button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            493,
            110,
            20,
            22
          ],
          "varname": "load_btn",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Load",
              "parameter_shortname": "Load",
              "parameter_type": 0,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 6
            }
          },
          "presentation": 1,
          "presentation_rect": [
            412,
            16,
            14,
            14
          ]
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            0,
            0,
            12,
            10
          ],
          "text": "Ld",
          "fontsize": 8,
          "presentation": 1,
          "presentation_rect": [
            427,
            17,
            12,
            10
          ],
          "textcolor": [
            0.65,
            0.65,
            0.65,
            1
          ],
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            528,
            110,
            122,
            22
          ],
          "text": "prepend loadCurrent"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "live.tab",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "",
            "float"
          ],
          "patching_rect": [
            200,
            350,
            480,
            22
          ],
          "varname": "param_tab",
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Category",
              "parameter_shortname": "Cat",
              "parameter_type": 2,
              "parameter_mmax": 1,
              "parameter_mmin": 0,
              "parameter_unitstyle": 0,
              "parameter_linknames": 1,
              "parameter_order": 903,
              "parameter_enum": [
                "SEQ",
                "OSC",
                "FILTER",
                "AMP",
                "ENV",
                "LFO",
                "MIX",
                "MOD"
              ]
            }
          },
          "presentation": 1,
          "presentation_rect": [
            131,
            32,
            784,
            18
          ],
          "num_lines_patching": 1,
          "num_lines_presentation": 1
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            695,
            350,
            76,
            22
          ],
          "text": "thispatcher"
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 9,
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            ""
          ],
          "patching_rect": [
            786,
            350,
            240,
            22
          ],
          "text": "sel 0 1 2 3 4 5 6 7"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            30,
            410,
            140,
            22
          ],
          "text": "script show panel_seq, script hide panel_osc, script hide panel_filter, script hide panel_amp, script hide panel_env, script hide panel_lfo, script hide panel_mix, script hide panel_mod, script show seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            175,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script show panel_osc, script hide panel_filter, script hide panel_amp, script hide panel_env, script hide panel_lfo, script hide panel_mix, script hide panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            320,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script hide panel_osc, script show panel_filter, script hide panel_amp, script hide panel_env, script hide panel_lfo, script hide panel_mix, script hide panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            465,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script hide panel_osc, script hide panel_filter, script show panel_amp, script hide panel_env, script hide panel_lfo, script hide panel_mix, script hide panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            610,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script hide panel_osc, script hide panel_filter, script hide panel_amp, script show panel_env, script hide panel_lfo, script hide panel_mix, script hide panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            755,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script hide panel_osc, script hide panel_filter, script hide panel_amp, script hide panel_env, script show panel_lfo, script hide panel_mix, script hide panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            900,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script hide panel_osc, script hide panel_filter, script hide panel_amp, script hide panel_env, script hide panel_lfo, script show panel_mix, script hide panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            1045,
            410,
            140,
            22
          ],
          "text": "script hide panel_seq, script hide panel_osc, script hide panel_filter, script hide panel_amp, script hide panel_env, script hide panel_lfo, script hide panel_mix, script show panel_mod, script hide seq_grid"
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            30,
            370,
            56,
            22
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            101,
            370,
            36,
            22
          ],
          "text": "int 0"
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 5,
          "outlettype": [
            "",
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            30,
            520,
            784,
            116
          ],
          "varname": "panel_seq",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-1",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    50,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-2",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    120,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-3",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    190,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-4",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    260,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-5",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    330,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-6",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "On/Off",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    10,
                    9,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-7",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    42,
                    8,
                    15,
                    15
                  ],
                  "varname": "seq_enabled",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Seq On/Off",
                      "parameter_shortname": "On/Off",
                      "parameter_type": 0,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 8
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    42,
                    8,
                    15,
                    15
                  ]
                }
              },
              {
                "box": {
                  "id": "s-8",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    26,
                    10
                  ],
                  "text": "Mode",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    73,
                    9,
                    26,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-9",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    101,
                    8,
                    64,
                    14
                  ],
                  "varname": "seq_mode",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Seq Mode",
                      "parameter_shortname": "Mode",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 9,
                      "parameter_enum": [
                        "Forward",
                        "Backward",
                        "PingPong",
                        "Random"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    101,
                    8,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-10",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    18,
                    10
                  ],
                  "text": "Len",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    181,
                    9,
                    18,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-11",
                  "maxclass": "live.numbox",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    201,
                    8,
                    30,
                    14
                  ],
                  "varname": "seq_length",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Seq Length",
                      "parameter_shortname": "Len",
                      "parameter_type": 0,
                      "parameter_mmax": 64,
                      "parameter_mmin": 1,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 10,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        16
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    201,
                    8,
                    30,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-12",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    22,
                    10
                  ],
                  "text": "Root",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    247,
                    9,
                    22,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-13",
                  "maxclass": "live.numbox",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    271,
                    8,
                    30,
                    14
                  ],
                  "varname": "root_note",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Root Note",
                      "parameter_shortname": "Root",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 11,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        48
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    271,
                    8,
                    30,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-14",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    26,
                    10
                  ],
                  "text": "Scale",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    317,
                    9,
                    26,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-15",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    345,
                    8,
                    72,
                    14
                  ],
                  "varname": "scale_select",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Scale",
                      "parameter_shortname": "Scale",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 12,
                      "parameter_enum": [
                        "Off",
                        "Chromatic",
                        "Minor",
                        "Major",
                        "Dorian",
                        "Lydian",
                        "LydMin",
                        "Locrian",
                        "Phrygian",
                        "PhrygDom",
                        "Mixolydian",
                        "MeloMin",
                        "HarmMin",
                        "BeBopMaj",
                        "BeBopDor",
                        "BeBopMix",
                        "BluesMin",
                        "BluesMaj",
                        "PentaMin",
                        "PentaMaj",
                        "HungMin",
                        "Ukrainian",
                        "Marva",
                        "Todi",
                        "WholeTn",
                        "Dim",
                        "SLocrian",
                        "Hirajoshi",
                        "InSen",
                        "Yo",
                        "Iwato",
                        "WhlHalf",
                        "Kumoi",
                        "Overtone",
                        "DoubHarm",
                        "Indian",
                        "Gypsy",
                        "NeapoMaj",
                        "NeapoMin",
                        "Enigmatic"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    345,
                    8,
                    72,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-16",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    250,
                    14
                  ],
                  "text": "Select a step in the grid to edit",
                  "fontsize": 9,
                  "presentation": 1,
                  "presentation_rect": [
                    10,
                    40,
                    250,
                    14
                  ],
                  "textcolor": [
                    0.45,
                    0.45,
                    0.45,
                    1
                  ],
                  "fontface": 0
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-7",
                    0
                  ],
                  "destination": [
                    "s-1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-9",
                    0
                  ],
                  "destination": [
                    "s-2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-11",
                    0
                  ],
                  "destination": [
                    "s-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-13",
                    0
                  ],
                  "destination": [
                    "s-4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-15",
                    0
                  ],
                  "destination": [
                    "s-5",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            150,
            520,
            784,
            116
          ],
          "varname": "panel_osc",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-17",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-18",
                  "maxclass": "live.tab",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    10,
                    10,
                    764,
                    16
                  ],
                  "varname": "osc_subtab",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc Select",
                      "parameter_shortname": "OscSel",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 900,
                      "parameter_enum": [
                        "Osc1",
                        "Osc2",
                        "Osc3",
                        "Osc4",
                        "Osc5",
                        "Osc6",
                        "Global"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    10,
                    2,
                    764,
                    16
                  ],
                  "num_lines_patching": 1,
                  "num_lines_presentation": 1
                }
              },
              {
                "box": {
                  "id": "s-19",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    10,
                    40,
                    76,
                    22
                  ],
                  "text": "thispatcher"
                }
              },
              {
                "box": {
                  "id": "s-20",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 8,
                  "outlettype": [
                    "bang",
                    "bang",
                    "bang",
                    "bang",
                    "bang",
                    "bang",
                    "bang",
                    ""
                  ],
                  "patching_rect": [
                    100,
                    40,
                    200,
                    22
                  ],
                  "text": "sel 0 1 2 3 4 5 6"
                }
              },
              {
                "box": {
                  "id": "s-21",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g0_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc1 Tuning",
                      "parameter_shortname": "O1 Tune",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 16,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    32,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-22",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 7",
                  "varname": "osc_g0_0_p"
                }
              },
              {
                "box": {
                  "id": "s-23",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g0_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc1 Fine Tuning",
                      "parameter_shortname": "O1 Fine",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 17,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    343,
                    32,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-24",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    343,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 8",
                  "varname": "osc_g0_1_p"
                }
              },
              {
                "box": {
                  "id": "s-25",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g0_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc1 Wave",
                      "parameter_shortname": "O1 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 18,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    32,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-26",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 9",
                  "varname": "osc_g0_2_p"
                }
              },
              {
                "box": {
                  "id": "s-27",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g0_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc1 Octave",
                      "parameter_shortname": "O1 Oct",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 19,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    441,
                    32,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-28",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    441,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 10",
                  "varname": "osc_g0_3_p"
                }
              },
              {
                "box": {
                  "id": "s-29",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g1_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc2 Tuning",
                      "parameter_shortname": "O2 Tune",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 24,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-30",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 11",
                  "varname": "osc_g1_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-31",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g1_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc2 Fine Tuning",
                      "parameter_shortname": "O2 Fine",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 25,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-32",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    343,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 12",
                  "varname": "osc_g1_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-33",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g1_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc2 Wave",
                      "parameter_shortname": "O2 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 26,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-34",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 13",
                  "varname": "osc_g1_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-35",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g1_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc2 Octave",
                      "parameter_shortname": "O2 Oct",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 27,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-36",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    441,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 14",
                  "varname": "osc_g1_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-37",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g2_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc3 Tuning",
                      "parameter_shortname": "O3 Tune",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 32,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-38",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 15",
                  "varname": "osc_g2_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-39",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g2_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc3 Fine Tuning",
                      "parameter_shortname": "O3 Fine",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 33,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-40",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    343,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 16",
                  "varname": "osc_g2_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-41",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g2_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc3 Wave",
                      "parameter_shortname": "O3 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 34,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-42",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 17",
                  "varname": "osc_g2_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-43",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g2_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc3 Octave",
                      "parameter_shortname": "O3 Oct",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 35,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-44",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    441,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 18",
                  "varname": "osc_g2_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-45",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g3_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc4 Tuning",
                      "parameter_shortname": "O4 Tune",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 40,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-46",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 19",
                  "varname": "osc_g3_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-47",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g3_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc4 Fine Tuning",
                      "parameter_shortname": "O4 Fine",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 41,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-48",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    343,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 20",
                  "varname": "osc_g3_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-49",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g3_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc4 Wave",
                      "parameter_shortname": "O4 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 42,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-50",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 21",
                  "varname": "osc_g3_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-51",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g3_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc4 Octave",
                      "parameter_shortname": "O4 Oct",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 43,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-52",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    441,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 22",
                  "varname": "osc_g3_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-53",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g4_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc5 Tuning",
                      "parameter_shortname": "O5 Tune",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 48,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-54",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 23",
                  "varname": "osc_g4_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-55",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g4_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc5 Fine Tuning",
                      "parameter_shortname": "O5 Fine",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 49,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-56",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    343,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 24",
                  "varname": "osc_g4_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-57",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g4_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc5 Wave",
                      "parameter_shortname": "O5 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 50,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-58",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 25",
                  "varname": "osc_g4_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-59",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g4_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc5 Octave",
                      "parameter_shortname": "O5 Oct",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 51,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-60",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    441,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 26",
                  "varname": "osc_g4_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-61",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g5_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc6 Tuning",
                      "parameter_shortname": "O6 Tune",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 56,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-62",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 27",
                  "varname": "osc_g5_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-63",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g5_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc6 Fine Tuning",
                      "parameter_shortname": "O6 Fine",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 57,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    343,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-64",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    343,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 28",
                  "varname": "osc_g5_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-65",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g5_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc6 Wave",
                      "parameter_shortname": "O6 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 58,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-66",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 29",
                  "varname": "osc_g5_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-67",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g5_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc6 Octave",
                      "parameter_shortname": "O6 Oct",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 59,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    441,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-68",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    441,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 30",
                  "varname": "osc_g5_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-69",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    171,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Play Mode Glide",
                      "parameter_shortname": "Glide",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 64,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    171,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-70",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    171,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 5",
                  "varname": "osc_g6_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-71",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    220,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc3>Osc1,2 FM",
                      "parameter_shortname": "FM>O1,2",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 65,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    220,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-72",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    220,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 31",
                  "varname": "osc_g6_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-73",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    269,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc3>Filter FM",
                      "parameter_shortname": "FM>Flt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 66,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    269,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-74",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    269,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 119",
                  "varname": "osc_g6_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-75",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    318,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc Pulse Width",
                      "parameter_shortname": "PulseW",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 67,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    318,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-76",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    318,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 33",
                  "varname": "osc_g6_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-77",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    367,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc Noise",
                      "parameter_shortname": "Noise",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 68,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    367,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-78",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    367,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 34",
                  "varname": "osc_g6_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-79",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    416,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_5",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc Wavetable",
                      "parameter_shortname": "WavTable",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 69,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    416,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-80",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    416,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 35",
                  "varname": "osc_g6_5_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-81",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    465,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_6",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc Sync2",
                      "parameter_shortname": "Sync2",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 70,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    465,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-82",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    465,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 36",
                  "varname": "osc_g6_6_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-83",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    514,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_7",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Osc Sync3",
                      "parameter_shortname": "Sync3",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 71,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    514,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-84",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    514,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 37",
                  "varname": "osc_g6_7_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-85",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    563,
                    32,
                    41,
                    48
                  ],
                  "varname": "osc_g6_8",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Play Mode",
                      "parameter_shortname": "PlayMode",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 72,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    563,
                    32,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-86",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    563,
                    85,
                    80,
                    22
                  ],
                  "text": "prepend cc 38",
                  "varname": "osc_g6_8_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-87",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    10,
                    70,
                    105,
                    22
                  ],
                  "text": "script show osc_g0_0, script show osc_g0_0_p, script show osc_g0_1, script show osc_g0_1_p, script show osc_g0_2, script show osc_g0_2_p, script show osc_g0_3, script show osc_g0_3_p, script hide osc_g1_0, script hide osc_g1_0_p, script hide osc_g1_1, script hide osc_g1_1_p, script hide osc_g1_2, script hide osc_g1_2_p, script hide osc_g1_3, script hide osc_g1_3_p, script hide osc_g2_0, script hide osc_g2_0_p, script hide osc_g2_1, script hide osc_g2_1_p, script hide osc_g2_2, script hide osc_g2_2_p, script hide osc_g2_3, script hide osc_g2_3_p, script hide osc_g3_0, script hide osc_g3_0_p, script hide osc_g3_1, script hide osc_g3_1_p, script hide osc_g3_2, script hide osc_g3_2_p, script hide osc_g3_3, script hide osc_g3_3_p, script hide osc_g4_0, script hide osc_g4_0_p, script hide osc_g4_1, script hide osc_g4_1_p, script hide osc_g4_2, script hide osc_g4_2_p, script hide osc_g4_3, script hide osc_g4_3_p, script hide osc_g5_0, script hide osc_g5_0_p, script hide osc_g5_1, script hide osc_g5_1_p, script hide osc_g5_2, script hide osc_g5_2_p, script hide osc_g5_3, script hide osc_g5_3_p, script hide osc_g6_0, script hide osc_g6_0_p, script hide osc_g6_1, script hide osc_g6_1_p, script hide osc_g6_2, script hide osc_g6_2_p, script hide osc_g6_3, script hide osc_g6_3_p, script hide osc_g6_4, script hide osc_g6_4_p, script hide osc_g6_5, script hide osc_g6_5_p, script hide osc_g6_6, script hide osc_g6_6_p, script hide osc_g6_7, script hide osc_g6_7_p, script hide osc_g6_8, script hide osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-88",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    120,
                    70,
                    105,
                    22
                  ],
                  "text": "script hide osc_g0_0, script hide osc_g0_0_p, script hide osc_g0_1, script hide osc_g0_1_p, script hide osc_g0_2, script hide osc_g0_2_p, script hide osc_g0_3, script hide osc_g0_3_p, script show osc_g1_0, script show osc_g1_0_p, script show osc_g1_1, script show osc_g1_1_p, script show osc_g1_2, script show osc_g1_2_p, script show osc_g1_3, script show osc_g1_3_p, script hide osc_g2_0, script hide osc_g2_0_p, script hide osc_g2_1, script hide osc_g2_1_p, script hide osc_g2_2, script hide osc_g2_2_p, script hide osc_g2_3, script hide osc_g2_3_p, script hide osc_g3_0, script hide osc_g3_0_p, script hide osc_g3_1, script hide osc_g3_1_p, script hide osc_g3_2, script hide osc_g3_2_p, script hide osc_g3_3, script hide osc_g3_3_p, script hide osc_g4_0, script hide osc_g4_0_p, script hide osc_g4_1, script hide osc_g4_1_p, script hide osc_g4_2, script hide osc_g4_2_p, script hide osc_g4_3, script hide osc_g4_3_p, script hide osc_g5_0, script hide osc_g5_0_p, script hide osc_g5_1, script hide osc_g5_1_p, script hide osc_g5_2, script hide osc_g5_2_p, script hide osc_g5_3, script hide osc_g5_3_p, script hide osc_g6_0, script hide osc_g6_0_p, script hide osc_g6_1, script hide osc_g6_1_p, script hide osc_g6_2, script hide osc_g6_2_p, script hide osc_g6_3, script hide osc_g6_3_p, script hide osc_g6_4, script hide osc_g6_4_p, script hide osc_g6_5, script hide osc_g6_5_p, script hide osc_g6_6, script hide osc_g6_6_p, script hide osc_g6_7, script hide osc_g6_7_p, script hide osc_g6_8, script hide osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-89",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    230,
                    70,
                    105,
                    22
                  ],
                  "text": "script hide osc_g0_0, script hide osc_g0_0_p, script hide osc_g0_1, script hide osc_g0_1_p, script hide osc_g0_2, script hide osc_g0_2_p, script hide osc_g0_3, script hide osc_g0_3_p, script hide osc_g1_0, script hide osc_g1_0_p, script hide osc_g1_1, script hide osc_g1_1_p, script hide osc_g1_2, script hide osc_g1_2_p, script hide osc_g1_3, script hide osc_g1_3_p, script show osc_g2_0, script show osc_g2_0_p, script show osc_g2_1, script show osc_g2_1_p, script show osc_g2_2, script show osc_g2_2_p, script show osc_g2_3, script show osc_g2_3_p, script hide osc_g3_0, script hide osc_g3_0_p, script hide osc_g3_1, script hide osc_g3_1_p, script hide osc_g3_2, script hide osc_g3_2_p, script hide osc_g3_3, script hide osc_g3_3_p, script hide osc_g4_0, script hide osc_g4_0_p, script hide osc_g4_1, script hide osc_g4_1_p, script hide osc_g4_2, script hide osc_g4_2_p, script hide osc_g4_3, script hide osc_g4_3_p, script hide osc_g5_0, script hide osc_g5_0_p, script hide osc_g5_1, script hide osc_g5_1_p, script hide osc_g5_2, script hide osc_g5_2_p, script hide osc_g5_3, script hide osc_g5_3_p, script hide osc_g6_0, script hide osc_g6_0_p, script hide osc_g6_1, script hide osc_g6_1_p, script hide osc_g6_2, script hide osc_g6_2_p, script hide osc_g6_3, script hide osc_g6_3_p, script hide osc_g6_4, script hide osc_g6_4_p, script hide osc_g6_5, script hide osc_g6_5_p, script hide osc_g6_6, script hide osc_g6_6_p, script hide osc_g6_7, script hide osc_g6_7_p, script hide osc_g6_8, script hide osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-90",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    340,
                    70,
                    105,
                    22
                  ],
                  "text": "script hide osc_g0_0, script hide osc_g0_0_p, script hide osc_g0_1, script hide osc_g0_1_p, script hide osc_g0_2, script hide osc_g0_2_p, script hide osc_g0_3, script hide osc_g0_3_p, script hide osc_g1_0, script hide osc_g1_0_p, script hide osc_g1_1, script hide osc_g1_1_p, script hide osc_g1_2, script hide osc_g1_2_p, script hide osc_g1_3, script hide osc_g1_3_p, script hide osc_g2_0, script hide osc_g2_0_p, script hide osc_g2_1, script hide osc_g2_1_p, script hide osc_g2_2, script hide osc_g2_2_p, script hide osc_g2_3, script hide osc_g2_3_p, script show osc_g3_0, script show osc_g3_0_p, script show osc_g3_1, script show osc_g3_1_p, script show osc_g3_2, script show osc_g3_2_p, script show osc_g3_3, script show osc_g3_3_p, script hide osc_g4_0, script hide osc_g4_0_p, script hide osc_g4_1, script hide osc_g4_1_p, script hide osc_g4_2, script hide osc_g4_2_p, script hide osc_g4_3, script hide osc_g4_3_p, script hide osc_g5_0, script hide osc_g5_0_p, script hide osc_g5_1, script hide osc_g5_1_p, script hide osc_g5_2, script hide osc_g5_2_p, script hide osc_g5_3, script hide osc_g5_3_p, script hide osc_g6_0, script hide osc_g6_0_p, script hide osc_g6_1, script hide osc_g6_1_p, script hide osc_g6_2, script hide osc_g6_2_p, script hide osc_g6_3, script hide osc_g6_3_p, script hide osc_g6_4, script hide osc_g6_4_p, script hide osc_g6_5, script hide osc_g6_5_p, script hide osc_g6_6, script hide osc_g6_6_p, script hide osc_g6_7, script hide osc_g6_7_p, script hide osc_g6_8, script hide osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-91",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    450,
                    70,
                    105,
                    22
                  ],
                  "text": "script hide osc_g0_0, script hide osc_g0_0_p, script hide osc_g0_1, script hide osc_g0_1_p, script hide osc_g0_2, script hide osc_g0_2_p, script hide osc_g0_3, script hide osc_g0_3_p, script hide osc_g1_0, script hide osc_g1_0_p, script hide osc_g1_1, script hide osc_g1_1_p, script hide osc_g1_2, script hide osc_g1_2_p, script hide osc_g1_3, script hide osc_g1_3_p, script hide osc_g2_0, script hide osc_g2_0_p, script hide osc_g2_1, script hide osc_g2_1_p, script hide osc_g2_2, script hide osc_g2_2_p, script hide osc_g2_3, script hide osc_g2_3_p, script hide osc_g3_0, script hide osc_g3_0_p, script hide osc_g3_1, script hide osc_g3_1_p, script hide osc_g3_2, script hide osc_g3_2_p, script hide osc_g3_3, script hide osc_g3_3_p, script show osc_g4_0, script show osc_g4_0_p, script show osc_g4_1, script show osc_g4_1_p, script show osc_g4_2, script show osc_g4_2_p, script show osc_g4_3, script show osc_g4_3_p, script hide osc_g5_0, script hide osc_g5_0_p, script hide osc_g5_1, script hide osc_g5_1_p, script hide osc_g5_2, script hide osc_g5_2_p, script hide osc_g5_3, script hide osc_g5_3_p, script hide osc_g6_0, script hide osc_g6_0_p, script hide osc_g6_1, script hide osc_g6_1_p, script hide osc_g6_2, script hide osc_g6_2_p, script hide osc_g6_3, script hide osc_g6_3_p, script hide osc_g6_4, script hide osc_g6_4_p, script hide osc_g6_5, script hide osc_g6_5_p, script hide osc_g6_6, script hide osc_g6_6_p, script hide osc_g6_7, script hide osc_g6_7_p, script hide osc_g6_8, script hide osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-92",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    560,
                    70,
                    105,
                    22
                  ],
                  "text": "script hide osc_g0_0, script hide osc_g0_0_p, script hide osc_g0_1, script hide osc_g0_1_p, script hide osc_g0_2, script hide osc_g0_2_p, script hide osc_g0_3, script hide osc_g0_3_p, script hide osc_g1_0, script hide osc_g1_0_p, script hide osc_g1_1, script hide osc_g1_1_p, script hide osc_g1_2, script hide osc_g1_2_p, script hide osc_g1_3, script hide osc_g1_3_p, script hide osc_g2_0, script hide osc_g2_0_p, script hide osc_g2_1, script hide osc_g2_1_p, script hide osc_g2_2, script hide osc_g2_2_p, script hide osc_g2_3, script hide osc_g2_3_p, script hide osc_g3_0, script hide osc_g3_0_p, script hide osc_g3_1, script hide osc_g3_1_p, script hide osc_g3_2, script hide osc_g3_2_p, script hide osc_g3_3, script hide osc_g3_3_p, script hide osc_g4_0, script hide osc_g4_0_p, script hide osc_g4_1, script hide osc_g4_1_p, script hide osc_g4_2, script hide osc_g4_2_p, script hide osc_g4_3, script hide osc_g4_3_p, script show osc_g5_0, script show osc_g5_0_p, script show osc_g5_1, script show osc_g5_1_p, script show osc_g5_2, script show osc_g5_2_p, script show osc_g5_3, script show osc_g5_3_p, script hide osc_g6_0, script hide osc_g6_0_p, script hide osc_g6_1, script hide osc_g6_1_p, script hide osc_g6_2, script hide osc_g6_2_p, script hide osc_g6_3, script hide osc_g6_3_p, script hide osc_g6_4, script hide osc_g6_4_p, script hide osc_g6_5, script hide osc_g6_5_p, script hide osc_g6_6, script hide osc_g6_6_p, script hide osc_g6_7, script hide osc_g6_7_p, script hide osc_g6_8, script hide osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-93",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    670,
                    70,
                    105,
                    22
                  ],
                  "text": "script hide osc_g0_0, script hide osc_g0_0_p, script hide osc_g0_1, script hide osc_g0_1_p, script hide osc_g0_2, script hide osc_g0_2_p, script hide osc_g0_3, script hide osc_g0_3_p, script hide osc_g1_0, script hide osc_g1_0_p, script hide osc_g1_1, script hide osc_g1_1_p, script hide osc_g1_2, script hide osc_g1_2_p, script hide osc_g1_3, script hide osc_g1_3_p, script hide osc_g2_0, script hide osc_g2_0_p, script hide osc_g2_1, script hide osc_g2_1_p, script hide osc_g2_2, script hide osc_g2_2_p, script hide osc_g2_3, script hide osc_g2_3_p, script hide osc_g3_0, script hide osc_g3_0_p, script hide osc_g3_1, script hide osc_g3_1_p, script hide osc_g3_2, script hide osc_g3_2_p, script hide osc_g3_3, script hide osc_g3_3_p, script hide osc_g4_0, script hide osc_g4_0_p, script hide osc_g4_1, script hide osc_g4_1_p, script hide osc_g4_2, script hide osc_g4_2_p, script hide osc_g4_3, script hide osc_g4_3_p, script hide osc_g5_0, script hide osc_g5_0_p, script hide osc_g5_1, script hide osc_g5_1_p, script hide osc_g5_2, script hide osc_g5_2_p, script hide osc_g5_3, script hide osc_g5_3_p, script show osc_g6_0, script show osc_g6_0_p, script show osc_g6_1, script show osc_g6_1_p, script show osc_g6_2, script show osc_g6_2_p, script show osc_g6_3, script show osc_g6_3_p, script show osc_g6_4, script show osc_g6_4_p, script show osc_g6_5, script show osc_g6_5_p, script show osc_g6_6, script show osc_g6_6_p, script show osc_g6_7, script show osc_g6_7_p, script show osc_g6_8, script show osc_g6_8_p"
                }
              },
              {
                "box": {
                  "id": "s-94",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "patching_rect": [
                    400,
                    10,
                    56,
                    22
                  ],
                  "text": "loadbang"
                }
              },
              {
                "box": {
                  "id": "s-95",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    400,
                    35,
                    36,
                    22
                  ],
                  "text": "int 0"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-18",
                    0
                  ],
                  "destination": [
                    "s-20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-21",
                    0
                  ],
                  "destination": [
                    "s-22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-22",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-23",
                    0
                  ],
                  "destination": [
                    "s-24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-24",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-25",
                    0
                  ],
                  "destination": [
                    "s-26",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-26",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-27",
                    0
                  ],
                  "destination": [
                    "s-28",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-28",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-29",
                    0
                  ],
                  "destination": [
                    "s-30",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-30",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-31",
                    0
                  ],
                  "destination": [
                    "s-32",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-32",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-33",
                    0
                  ],
                  "destination": [
                    "s-34",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-34",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-35",
                    0
                  ],
                  "destination": [
                    "s-36",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-36",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-37",
                    0
                  ],
                  "destination": [
                    "s-38",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-38",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-39",
                    0
                  ],
                  "destination": [
                    "s-40",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-40",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-41",
                    0
                  ],
                  "destination": [
                    "s-42",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-42",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-43",
                    0
                  ],
                  "destination": [
                    "s-44",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-44",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-45",
                    0
                  ],
                  "destination": [
                    "s-46",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-46",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-47",
                    0
                  ],
                  "destination": [
                    "s-48",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-48",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-49",
                    0
                  ],
                  "destination": [
                    "s-50",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-50",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-51",
                    0
                  ],
                  "destination": [
                    "s-52",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-52",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-53",
                    0
                  ],
                  "destination": [
                    "s-54",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-54",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-55",
                    0
                  ],
                  "destination": [
                    "s-56",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-56",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-57",
                    0
                  ],
                  "destination": [
                    "s-58",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-58",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-59",
                    0
                  ],
                  "destination": [
                    "s-60",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-60",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-61",
                    0
                  ],
                  "destination": [
                    "s-62",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-62",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-63",
                    0
                  ],
                  "destination": [
                    "s-64",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-64",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-65",
                    0
                  ],
                  "destination": [
                    "s-66",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-66",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-67",
                    0
                  ],
                  "destination": [
                    "s-68",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-68",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-69",
                    0
                  ],
                  "destination": [
                    "s-70",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-70",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-71",
                    0
                  ],
                  "destination": [
                    "s-72",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-72",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-73",
                    0
                  ],
                  "destination": [
                    "s-74",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-74",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-75",
                    0
                  ],
                  "destination": [
                    "s-76",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-76",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-77",
                    0
                  ],
                  "destination": [
                    "s-78",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-78",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-79",
                    0
                  ],
                  "destination": [
                    "s-80",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-80",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-81",
                    0
                  ],
                  "destination": [
                    "s-82",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-82",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-83",
                    0
                  ],
                  "destination": [
                    "s-84",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-84",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-85",
                    0
                  ],
                  "destination": [
                    "s-86",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-86",
                    0
                  ],
                  "destination": [
                    "s-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    0
                  ],
                  "destination": [
                    "s-87",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-87",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    1
                  ],
                  "destination": [
                    "s-88",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-88",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    2
                  ],
                  "destination": [
                    "s-89",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-89",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    3
                  ],
                  "destination": [
                    "s-90",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-90",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    4
                  ],
                  "destination": [
                    "s-91",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-91",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    5
                  ],
                  "destination": [
                    "s-92",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-92",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-20",
                    6
                  ],
                  "destination": [
                    "s-93",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-93",
                    0
                  ],
                  "destination": [
                    "s-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-94",
                    0
                  ],
                  "destination": [
                    "s-95",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-95",
                    0
                  ],
                  "destination": [
                    "s-20",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            270,
            520,
            784,
            116
          ],
          "varname": "panel_filter",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-96",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-97",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    60,
                    10
                  ],
                  "text": "FILTER",
                  "fontsize": 9,
                  "presentation": 1,
                  "presentation_rect": [
                    8,
                    4,
                    60,
                    10
                  ],
                  "textcolor": [
                    0.8,
                    0.8,
                    0.8,
                    1
                  ],
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "s-98",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    120,
                    10
                  ],
                  "text": "FILTER ENVELOPE",
                  "fontsize": 9,
                  "presentation": 1,
                  "presentation_rect": [
                    262,
                    4,
                    120,
                    10
                  ],
                  "textcolor": [
                    0.8,
                    0.8,
                    0.8,
                    1
                  ],
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "s-99",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    8,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_40",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Filter Cutoff",
                      "parameter_shortname": "Flt Cutoff",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 80,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    8,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-100",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    8,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 40"
                }
              },
              {
                "box": {
                  "id": "s-101",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    55,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_41",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Filter Resonance",
                      "parameter_shortname": "Flt Reso",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 81,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    55,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-102",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    55,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 41"
                }
              },
              {
                "box": {
                  "id": "s-103",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    102,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_42",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Filter Type",
                      "parameter_shortname": "Flt Type",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 82,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    102,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-104",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    102,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 42"
                }
              },
              {
                "box": {
                  "id": "s-105",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    149,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_43",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Filter Track",
                      "parameter_shortname": "Flt Track",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 83,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    149,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-106",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    149,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 43"
                }
              },
              {
                "box": {
                  "id": "s-107",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    262,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_59",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Delay",
                      "parameter_shortname": "E2 Delay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 88,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    262,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-108",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    262,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 59"
                }
              },
              {
                "box": {
                  "id": "s-109",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    309,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_60",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Attack",
                      "parameter_shortname": "E2 Atk",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 89,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    309,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-110",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    309,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 60"
                }
              },
              {
                "box": {
                  "id": "s-111",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    356,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_61",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Decay",
                      "parameter_shortname": "E2 Decay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 90,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    356,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-112",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    356,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 61"
                }
              },
              {
                "box": {
                  "id": "s-113",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    403,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_62",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Sustain",
                      "parameter_shortname": "E2 Sus",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 91,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    403,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-114",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    403,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 62"
                }
              },
              {
                "box": {
                  "id": "s-115",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    450,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_63",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Release",
                      "parameter_shortname": "E2 Rel",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 92,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    450,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-116",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    450,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 63"
                }
              },
              {
                "box": {
                  "id": "s-117",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    497,
                    20,
                    41,
                    48
                  ],
                  "varname": "flt_39",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Amount",
                      "parameter_shortname": "E2 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 93,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    497,
                    20,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-118",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    497,
                    73,
                    80,
                    22
                  ],
                  "text": "prepend cc 39"
                }
              },
              {
                "box": {
                  "id": "s-119",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    544,
                    34,
                    64,
                    14
                  ],
                  "varname": "flt_65",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Target",
                      "parameter_shortname": "E2 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 94,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    544,
                    34,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-120",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    544,
                    54,
                    80,
                    22
                  ],
                  "text": "prepend cc 65"
                }
              },
              {
                "box": {
                  "id": "s-121",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    544,
                    22,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-122",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    591,
                    34,
                    15,
                    15
                  ],
                  "varname": "flt_66",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env2 Loop",
                      "parameter_shortname": "E2 Loop",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 95,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    591,
                    34,
                    15,
                    15
                  ]
                }
              },
              {
                "box": {
                  "id": "s-123",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    591,
                    54,
                    80,
                    22
                  ],
                  "text": "prepend cc 66"
                }
              },
              {
                "box": {
                  "id": "s-124",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Loop",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    591,
                    22,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-99",
                    0
                  ],
                  "destination": [
                    "s-100",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-100",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-101",
                    0
                  ],
                  "destination": [
                    "s-102",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-102",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-103",
                    0
                  ],
                  "destination": [
                    "s-104",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-104",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-105",
                    0
                  ],
                  "destination": [
                    "s-106",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-106",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-107",
                    0
                  ],
                  "destination": [
                    "s-108",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-108",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-109",
                    0
                  ],
                  "destination": [
                    "s-110",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-110",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-111",
                    0
                  ],
                  "destination": [
                    "s-112",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-112",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-113",
                    0
                  ],
                  "destination": [
                    "s-114",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-114",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-115",
                    0
                  ],
                  "destination": [
                    "s-116",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-116",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-117",
                    0
                  ],
                  "destination": [
                    "s-118",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-118",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-119",
                    0
                  ],
                  "destination": [
                    "s-120",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-120",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-122",
                    0
                  ],
                  "destination": [
                    "s-123",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-123",
                    0
                  ],
                  "destination": [
                    "s-96",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            390,
            520,
            784,
            116
          ],
          "varname": "panel_amp",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-125",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-126",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    120,
                    10
                  ],
                  "text": "AMP ENVELOPE",
                  "fontsize": 9,
                  "presentation": 1,
                  "presentation_rect": [
                    8,
                    4,
                    120,
                    10
                  ],
                  "textcolor": [
                    0.8,
                    0.8,
                    0.8,
                    1
                  ],
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "s-127",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    180,
                    22,
                    41,
                    48
                  ],
                  "varname": "amp_51",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Delay",
                      "parameter_shortname": "E1 Delay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 96,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    180,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-128",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    180,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 51"
                }
              },
              {
                "box": {
                  "id": "s-129",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    233,
                    22,
                    41,
                    48
                  ],
                  "varname": "amp_52",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Attack",
                      "parameter_shortname": "E1 Atk",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 97,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    233,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-130",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    233,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 52"
                }
              },
              {
                "box": {
                  "id": "s-131",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    286,
                    22,
                    41,
                    48
                  ],
                  "varname": "amp_53",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Decay",
                      "parameter_shortname": "E1 Decay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 98,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    286,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-132",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    286,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 53"
                }
              },
              {
                "box": {
                  "id": "s-133",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    339,
                    22,
                    41,
                    48
                  ],
                  "varname": "amp_54",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Sustain",
                      "parameter_shortname": "E1 Sus",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 99,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    339,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-134",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    339,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 54"
                }
              },
              {
                "box": {
                  "id": "s-135",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    22,
                    41,
                    48
                  ],
                  "varname": "amp_55",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Release",
                      "parameter_shortname": "E1 Rel",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 100,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-136",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 55"
                }
              },
              {
                "box": {
                  "id": "s-137",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    445,
                    22,
                    41,
                    48
                  ],
                  "varname": "amp_56",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Amount",
                      "parameter_shortname": "E1 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 101,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    445,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-138",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    445,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 56"
                }
              },
              {
                "box": {
                  "id": "s-139",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    498,
                    36,
                    64,
                    14
                  ],
                  "varname": "amp_57",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Target",
                      "parameter_shortname": "E1 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 102,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    498,
                    36,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-140",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    498,
                    56,
                    80,
                    22
                  ],
                  "text": "prepend cc 57"
                }
              },
              {
                "box": {
                  "id": "s-141",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    498,
                    24,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-142",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    551,
                    36,
                    15,
                    15
                  ],
                  "varname": "amp_58",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env1 Loop",
                      "parameter_shortname": "E1 Loop",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 103,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    551,
                    36,
                    15,
                    15
                  ]
                }
              },
              {
                "box": {
                  "id": "s-143",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    551,
                    56,
                    80,
                    22
                  ],
                  "text": "prepend cc 58"
                }
              },
              {
                "box": {
                  "id": "s-144",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Loop",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    551,
                    24,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-127",
                    0
                  ],
                  "destination": [
                    "s-128",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-128",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-129",
                    0
                  ],
                  "destination": [
                    "s-130",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-130",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-131",
                    0
                  ],
                  "destination": [
                    "s-132",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-132",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-133",
                    0
                  ],
                  "destination": [
                    "s-134",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-134",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-135",
                    0
                  ],
                  "destination": [
                    "s-136",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-136",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-137",
                    0
                  ],
                  "destination": [
                    "s-138",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-138",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-139",
                    0
                  ],
                  "destination": [
                    "s-140",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-140",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-142",
                    0
                  ],
                  "destination": [
                    "s-143",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-143",
                    0
                  ],
                  "destination": [
                    "s-125",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            510,
            520,
            784,
            116
          ],
          "varname": "panel_env",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-145",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-146",
                  "maxclass": "live.tab",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    10,
                    10,
                    764,
                    16
                  ],
                  "varname": "env_subtab",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env Select",
                      "parameter_shortname": "EnvSel",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 901,
                      "parameter_enum": [
                        "Env3",
                        "Env4",
                        "Env5"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    10,
                    2,
                    764,
                    16
                  ],
                  "num_lines_patching": 1,
                  "num_lines_presentation": 1
                }
              },
              {
                "box": {
                  "id": "s-147",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    10,
                    40,
                    76,
                    22
                  ],
                  "text": "thispatcher"
                }
              },
              {
                "box": {
                  "id": "s-148",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 4,
                  "outlettype": [
                    "bang",
                    "bang",
                    "bang",
                    ""
                  ],
                  "patching_rect": [
                    100,
                    40,
                    120,
                    22
                  ],
                  "text": "sel 0 1 2"
                }
              },
              {
                "box": {
                  "id": "s-149",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    180,
                    34,
                    41,
                    48
                  ],
                  "varname": "env3_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Delay",
                      "parameter_shortname": "E3 Delay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 104,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    180,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-150",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    180,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 67",
                  "varname": "env3_0_p"
                }
              },
              {
                "box": {
                  "id": "s-151",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    233,
                    34,
                    41,
                    48
                  ],
                  "varname": "env3_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Attack",
                      "parameter_shortname": "E3 Atk",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 105,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    233,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-152",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    233,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 68",
                  "varname": "env3_1_p"
                }
              },
              {
                "box": {
                  "id": "s-153",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    286,
                    34,
                    41,
                    48
                  ],
                  "varname": "env3_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Decay",
                      "parameter_shortname": "E3 Decay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 106,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    286,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-154",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    286,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 69",
                  "varname": "env3_2_p"
                }
              },
              {
                "box": {
                  "id": "s-155",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    339,
                    34,
                    41,
                    48
                  ],
                  "varname": "env3_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Sustain",
                      "parameter_shortname": "E3 Sus",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 107,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    339,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-156",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    339,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 70",
                  "varname": "env3_3_p"
                }
              },
              {
                "box": {
                  "id": "s-157",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    392,
                    34,
                    41,
                    48
                  ],
                  "varname": "env3_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Release",
                      "parameter_shortname": "E3 Rel",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 108,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    392,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-158",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    392,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 71",
                  "varname": "env3_4_p"
                }
              },
              {
                "box": {
                  "id": "s-159",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    445,
                    34,
                    41,
                    48
                  ],
                  "varname": "env3_5",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Amount",
                      "parameter_shortname": "E3 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 109,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    445,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-160",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    445,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 72",
                  "varname": "env3_5_p"
                }
              },
              {
                "box": {
                  "id": "s-161",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    498,
                    48,
                    64,
                    14
                  ],
                  "varname": "env3_6",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Target",
                      "parameter_shortname": "E3 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 110,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    498,
                    48,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-162",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    498,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 73",
                  "varname": "env3_6_p"
                }
              },
              {
                "box": {
                  "id": "s-163",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    498,
                    36,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-164",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    551,
                    48,
                    15,
                    15
                  ],
                  "varname": "env3_7",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env3 Loop",
                      "parameter_shortname": "E3 Loop",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 111,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    551,
                    48,
                    15,
                    15
                  ]
                }
              },
              {
                "box": {
                  "id": "s-165",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    551,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 74",
                  "varname": "env3_7_p"
                }
              },
              {
                "box": {
                  "id": "s-166",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Loop",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    551,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-167",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    206,
                    34,
                    41,
                    48
                  ],
                  "varname": "env4_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Delay",
                      "parameter_shortname": "E4 Delay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 112,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    206,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-168",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    206,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 75",
                  "varname": "env4_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-169",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    259,
                    34,
                    41,
                    48
                  ],
                  "varname": "env4_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Attack",
                      "parameter_shortname": "E4 Atk",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 113,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    259,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-170",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    259,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 76",
                  "varname": "env4_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-171",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    312,
                    34,
                    41,
                    48
                  ],
                  "varname": "env4_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Decay",
                      "parameter_shortname": "E4 Decay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 114,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    312,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-172",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    312,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 77",
                  "varname": "env4_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-173",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    365,
                    34,
                    41,
                    48
                  ],
                  "varname": "env4_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Sustain",
                      "parameter_shortname": "E4 Sus",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 115,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    365,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-174",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    365,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 78",
                  "varname": "env4_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-175",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    418,
                    34,
                    41,
                    48
                  ],
                  "varname": "env4_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Release",
                      "parameter_shortname": "E4 Rel",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 116,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    418,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-176",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    418,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 79",
                  "varname": "env4_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-177",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    471,
                    34,
                    41,
                    48
                  ],
                  "varname": "env4_5",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Amount",
                      "parameter_shortname": "E4 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 117,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    471,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-178",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    471,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 80",
                  "varname": "env4_5_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-179",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    524,
                    48,
                    15,
                    15
                  ],
                  "varname": "env4_6",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env4 Loop",
                      "parameter_shortname": "E4 Loop",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 118,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    524,
                    48,
                    15,
                    15
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-180",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    524,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 82",
                  "varname": "env4_6_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-181",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Loop",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    524,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-182",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    206,
                    34,
                    41,
                    48
                  ],
                  "varname": "env5_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Delay",
                      "parameter_shortname": "E5 Delay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 120,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    206,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-183",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    206,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 83",
                  "varname": "env5_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-184",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    259,
                    34,
                    41,
                    48
                  ],
                  "varname": "env5_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Attack",
                      "parameter_shortname": "E5 Atk",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 121,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    259,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-185",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    259,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 84",
                  "varname": "env5_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-186",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    312,
                    34,
                    41,
                    48
                  ],
                  "varname": "env5_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Decay",
                      "parameter_shortname": "E5 Decay",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 122,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    312,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-187",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    312,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 85",
                  "varname": "env5_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-188",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    365,
                    34,
                    41,
                    48
                  ],
                  "varname": "env5_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Sustain",
                      "parameter_shortname": "E5 Sus",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 123,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    365,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-189",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    365,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 86",
                  "varname": "env5_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-190",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    418,
                    34,
                    41,
                    48
                  ],
                  "varname": "env5_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Release",
                      "parameter_shortname": "E5 Rel",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 124,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    418,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-191",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    418,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 87",
                  "varname": "env5_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-192",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    471,
                    34,
                    41,
                    48
                  ],
                  "varname": "env5_5",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Amount",
                      "parameter_shortname": "E5 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 125,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    471,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-193",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    471,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 88",
                  "varname": "env5_5_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-194",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    524,
                    48,
                    15,
                    15
                  ],
                  "varname": "env5_6",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Env5 Loop",
                      "parameter_shortname": "E5 Loop",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 126,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    524,
                    48,
                    15,
                    15
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-195",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    524,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 90",
                  "varname": "env5_6_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-196",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Loop",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    524,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-197",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    10,
                    70,
                    240,
                    22
                  ],
                  "text": "script show env3_0, script show env3_0_p, script show env3_1, script show env3_1_p, script show env3_2, script show env3_2_p, script show env3_3, script show env3_3_p, script show env3_4, script show env3_4_p, script show env3_5, script show env3_5_p, script show env3_6, script show env3_6_p, script show s-163, script show env3_7, script show env3_7_p, script show s-166, script hide env4_0, script hide env4_0_p, script hide env4_1, script hide env4_1_p, script hide env4_2, script hide env4_2_p, script hide env4_3, script hide env4_3_p, script hide env4_4, script hide env4_4_p, script hide env4_5, script hide env4_5_p, script hide env4_6, script hide env4_6_p, script hide s-181, script hide env5_0, script hide env5_0_p, script hide env5_1, script hide env5_1_p, script hide env5_2, script hide env5_2_p, script hide env5_3, script hide env5_3_p, script hide env5_4, script hide env5_4_p, script hide env5_5, script hide env5_5_p, script hide env5_6, script hide env5_6_p, script hide s-196"
                }
              },
              {
                "box": {
                  "id": "s-198",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    260,
                    70,
                    240,
                    22
                  ],
                  "text": "script hide env3_0, script hide env3_0_p, script hide env3_1, script hide env3_1_p, script hide env3_2, script hide env3_2_p, script hide env3_3, script hide env3_3_p, script hide env3_4, script hide env3_4_p, script hide env3_5, script hide env3_5_p, script hide env3_6, script hide env3_6_p, script hide s-163, script hide env3_7, script hide env3_7_p, script hide s-166, script show env4_0, script show env4_0_p, script show env4_1, script show env4_1_p, script show env4_2, script show env4_2_p, script show env4_3, script show env4_3_p, script show env4_4, script show env4_4_p, script show env4_5, script show env4_5_p, script show env4_6, script show env4_6_p, script show s-181, script hide env5_0, script hide env5_0_p, script hide env5_1, script hide env5_1_p, script hide env5_2, script hide env5_2_p, script hide env5_3, script hide env5_3_p, script hide env5_4, script hide env5_4_p, script hide env5_5, script hide env5_5_p, script hide env5_6, script hide env5_6_p, script hide s-196"
                }
              },
              {
                "box": {
                  "id": "s-199",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    510,
                    70,
                    240,
                    22
                  ],
                  "text": "script hide env3_0, script hide env3_0_p, script hide env3_1, script hide env3_1_p, script hide env3_2, script hide env3_2_p, script hide env3_3, script hide env3_3_p, script hide env3_4, script hide env3_4_p, script hide env3_5, script hide env3_5_p, script hide env3_6, script hide env3_6_p, script hide s-163, script hide env3_7, script hide env3_7_p, script hide s-166, script hide env4_0, script hide env4_0_p, script hide env4_1, script hide env4_1_p, script hide env4_2, script hide env4_2_p, script hide env4_3, script hide env4_3_p, script hide env4_4, script hide env4_4_p, script hide env4_5, script hide env4_5_p, script hide env4_6, script hide env4_6_p, script hide s-181, script show env5_0, script show env5_0_p, script show env5_1, script show env5_1_p, script show env5_2, script show env5_2_p, script show env5_3, script show env5_3_p, script show env5_4, script show env5_4_p, script show env5_5, script show env5_5_p, script show env5_6, script show env5_6_p, script show s-196"
                }
              },
              {
                "box": {
                  "id": "s-200",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "patching_rect": [
                    400,
                    10,
                    56,
                    22
                  ],
                  "text": "loadbang"
                }
              },
              {
                "box": {
                  "id": "s-201",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    400,
                    35,
                    36,
                    22
                  ],
                  "text": "int 0"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-146",
                    0
                  ],
                  "destination": [
                    "s-148",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-149",
                    0
                  ],
                  "destination": [
                    "s-150",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-150",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-151",
                    0
                  ],
                  "destination": [
                    "s-152",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-152",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-153",
                    0
                  ],
                  "destination": [
                    "s-154",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-154",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-155",
                    0
                  ],
                  "destination": [
                    "s-156",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-156",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-157",
                    0
                  ],
                  "destination": [
                    "s-158",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-158",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-159",
                    0
                  ],
                  "destination": [
                    "s-160",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-160",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-161",
                    0
                  ],
                  "destination": [
                    "s-162",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-162",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-164",
                    0
                  ],
                  "destination": [
                    "s-165",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-165",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-167",
                    0
                  ],
                  "destination": [
                    "s-168",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-168",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-169",
                    0
                  ],
                  "destination": [
                    "s-170",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-170",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-171",
                    0
                  ],
                  "destination": [
                    "s-172",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-172",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-173",
                    0
                  ],
                  "destination": [
                    "s-174",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-174",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-175",
                    0
                  ],
                  "destination": [
                    "s-176",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-176",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-177",
                    0
                  ],
                  "destination": [
                    "s-178",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-178",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-179",
                    0
                  ],
                  "destination": [
                    "s-180",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-180",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-182",
                    0
                  ],
                  "destination": [
                    "s-183",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-183",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-184",
                    0
                  ],
                  "destination": [
                    "s-185",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-185",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-186",
                    0
                  ],
                  "destination": [
                    "s-187",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-187",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-188",
                    0
                  ],
                  "destination": [
                    "s-189",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-189",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-190",
                    0
                  ],
                  "destination": [
                    "s-191",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-191",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-192",
                    0
                  ],
                  "destination": [
                    "s-193",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-193",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-194",
                    0
                  ],
                  "destination": [
                    "s-195",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-195",
                    0
                  ],
                  "destination": [
                    "s-145",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-148",
                    0
                  ],
                  "destination": [
                    "s-197",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-197",
                    0
                  ],
                  "destination": [
                    "s-147",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-148",
                    1
                  ],
                  "destination": [
                    "s-198",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-198",
                    0
                  ],
                  "destination": [
                    "s-147",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-148",
                    2
                  ],
                  "destination": [
                    "s-199",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-199",
                    0
                  ],
                  "destination": [
                    "s-147",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-200",
                    0
                  ],
                  "destination": [
                    "s-201",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-201",
                    0
                  ],
                  "destination": [
                    "s-148",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            630,
            520,
            784,
            116
          ],
          "varname": "panel_lfo",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-202",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-203",
                  "maxclass": "live.tab",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    10,
                    10,
                    764,
                    16
                  ],
                  "varname": "lfo_subtab",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO Select",
                      "parameter_shortname": "LFOSel",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 902,
                      "parameter_enum": [
                        "LFO1",
                        "LFO2",
                        "LFO3",
                        "LFO4",
                        "LFO5"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    10,
                    2,
                    764,
                    16
                  ],
                  "num_lines_patching": 1,
                  "num_lines_presentation": 1
                }
              },
              {
                "box": {
                  "id": "s-204",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    10,
                    40,
                    76,
                    22
                  ],
                  "text": "thispatcher"
                }
              },
              {
                "box": {
                  "id": "s-205",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 6,
                  "outlettype": [
                    "bang",
                    "bang",
                    "bang",
                    "bang",
                    "bang",
                    ""
                  ],
                  "patching_rect": [
                    100,
                    40,
                    160,
                    22
                  ],
                  "text": "sel 0 1 2 3 4"
                }
              },
              {
                "box": {
                  "id": "s-206",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo1_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO1 Rate",
                      "parameter_shortname": "L1 Rate",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 128,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    239,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-207",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    239,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 91",
                  "varname": "lfo1_0_p"
                }
              },
              {
                "box": {
                  "id": "s-208",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo1_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO1 Wave",
                      "parameter_shortname": "L1 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 129,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    300,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-209",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    300,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 92",
                  "varname": "lfo1_1_p"
                }
              },
              {
                "box": {
                  "id": "s-210",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo1_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO1 Amount",
                      "parameter_shortname": "L1 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 130,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    361,
                    34,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-211",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    361,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 93",
                  "varname": "lfo1_2_p"
                }
              },
              {
                "box": {
                  "id": "s-212",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "varname": "lfo1_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO1 Target",
                      "parameter_shortname": "L1 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 131,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    48,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-213",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    422,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 94",
                  "varname": "lfo1_3_p"
                }
              },
              {
                "box": {
                  "id": "s-214",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    36,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-215",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "varname": "lfo1_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO1 Sync",
                      "parameter_shortname": "L1 Sync",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 132,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    48,
                    15,
                    15
                  ]
                }
              },
              {
                "box": {
                  "id": "s-216",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 95",
                  "varname": "lfo1_4_p"
                }
              },
              {
                "box": {
                  "id": "s-217",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Sync",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-218",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo2_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO2 Rate",
                      "parameter_shortname": "L2 Rate",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 136,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-219",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    239,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 96",
                  "varname": "lfo2_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-220",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo2_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO2 Wave",
                      "parameter_shortname": "L2 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 137,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-221",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    300,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 97",
                  "varname": "lfo2_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-222",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo2_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO2 Amount",
                      "parameter_shortname": "L2 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 138,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-223",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    361,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 98",
                  "varname": "lfo2_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-224",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "varname": "lfo2_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO2 Target",
                      "parameter_shortname": "L2 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 139,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-225",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    422,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 99",
                  "varname": "lfo2_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-226",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    36,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-227",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "varname": "lfo2_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO2 Sync",
                      "parameter_shortname": "L2 Sync",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 140,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-228",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 100",
                  "varname": "lfo2_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-229",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Sync",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-230",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo3_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO3 Rate",
                      "parameter_shortname": "L3 Rate",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 144,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-231",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    239,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 101",
                  "varname": "lfo3_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-232",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo3_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO3 Wave",
                      "parameter_shortname": "L3 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 145,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-233",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    300,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 102",
                  "varname": "lfo3_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-234",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo3_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO3 Amount",
                      "parameter_shortname": "L3 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 146,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-235",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    361,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 103",
                  "varname": "lfo3_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-236",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "varname": "lfo3_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO3 Target",
                      "parameter_shortname": "L3 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 147,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-237",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    422,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 104",
                  "varname": "lfo3_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-238",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    36,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-239",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "varname": "lfo3_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO3 Sync",
                      "parameter_shortname": "L3 Sync",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 148,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-240",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 105",
                  "varname": "lfo3_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-241",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Sync",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-242",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo4_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO4 Rate",
                      "parameter_shortname": "L4 Rate",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 152,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-243",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    239,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 106",
                  "varname": "lfo4_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-244",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo4_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO4 Wave",
                      "parameter_shortname": "L4 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 153,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-245",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    300,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 107",
                  "varname": "lfo4_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-246",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo4_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO4 Amount",
                      "parameter_shortname": "L4 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 154,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-247",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    361,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 108",
                  "varname": "lfo4_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-248",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "varname": "lfo4_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO4 Target",
                      "parameter_shortname": "L4 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 155,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-249",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    422,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 109",
                  "varname": "lfo4_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-250",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    36,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-251",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "varname": "lfo4_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO4 Sync",
                      "parameter_shortname": "L4 Sync",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 156,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-252",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 110",
                  "varname": "lfo4_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-253",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Sync",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-254",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo5_0",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO5 Rate",
                      "parameter_shortname": "L5 Rate",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 160,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    239,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-255",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    239,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 111",
                  "varname": "lfo5_0_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-256",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo5_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO5 Wave",
                      "parameter_shortname": "L5 Wave",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 161,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    300,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-257",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    300,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 112",
                  "varname": "lfo5_1_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-258",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "varname": "lfo5_2",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO5 Amount",
                      "parameter_shortname": "L5 Amt",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 162,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    361,
                    34,
                    41,
                    48
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-259",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    361,
                    87,
                    80,
                    22
                  ],
                  "text": "prepend cc 113",
                  "varname": "lfo5_2_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-260",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "varname": "lfo5_3",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO5 Target",
                      "parameter_shortname": "L5 Tgt",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 163,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    48,
                    64,
                    14
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-261",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    422,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 114",
                  "varname": "lfo5_3_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-262",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    40,
                    10
                  ],
                  "text": "Target",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    422,
                    36,
                    40,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-263",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "varname": "lfo5_4",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "LFO5 Sync",
                      "parameter_shortname": "L5 Sync",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 164,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    48,
                    15,
                    15
                  ],
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-264",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    483,
                    68,
                    80,
                    22
                  ],
                  "text": "prepend cc 115",
                  "varname": "lfo5_4_p",
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-265",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    30,
                    10
                  ],
                  "text": "Sync",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    483,
                    36,
                    30,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0,
                  "hidden": 1
                }
              },
              {
                "box": {
                  "id": "s-266",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    10,
                    70,
                    155,
                    22
                  ],
                  "text": "script show lfo1_0, script show lfo1_0_p, script show lfo1_1, script show lfo1_1_p, script show lfo1_2, script show lfo1_2_p, script show lfo1_3, script show lfo1_3_p, script show s-214, script show lfo1_4, script show lfo1_4_p, script show s-217, script hide lfo2_0, script hide lfo2_0_p, script hide lfo2_1, script hide lfo2_1_p, script hide lfo2_2, script hide lfo2_2_p, script hide lfo2_3, script hide lfo2_3_p, script hide s-226, script hide lfo2_4, script hide lfo2_4_p, script hide s-229, script hide lfo3_0, script hide lfo3_0_p, script hide lfo3_1, script hide lfo3_1_p, script hide lfo3_2, script hide lfo3_2_p, script hide lfo3_3, script hide lfo3_3_p, script hide s-238, script hide lfo3_4, script hide lfo3_4_p, script hide s-241, script hide lfo4_0, script hide lfo4_0_p, script hide lfo4_1, script hide lfo4_1_p, script hide lfo4_2, script hide lfo4_2_p, script hide lfo4_3, script hide lfo4_3_p, script hide s-250, script hide lfo4_4, script hide lfo4_4_p, script hide s-253, script hide lfo5_0, script hide lfo5_0_p, script hide lfo5_1, script hide lfo5_1_p, script hide lfo5_2, script hide lfo5_2_p, script hide lfo5_3, script hide lfo5_3_p, script hide s-262, script hide lfo5_4, script hide lfo5_4_p, script hide s-265"
                }
              },
              {
                "box": {
                  "id": "s-267",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    170,
                    70,
                    155,
                    22
                  ],
                  "text": "script hide lfo1_0, script hide lfo1_0_p, script hide lfo1_1, script hide lfo1_1_p, script hide lfo1_2, script hide lfo1_2_p, script hide lfo1_3, script hide lfo1_3_p, script hide s-214, script hide lfo1_4, script hide lfo1_4_p, script hide s-217, script show lfo2_0, script show lfo2_0_p, script show lfo2_1, script show lfo2_1_p, script show lfo2_2, script show lfo2_2_p, script show lfo2_3, script show lfo2_3_p, script show s-226, script show lfo2_4, script show lfo2_4_p, script show s-229, script hide lfo3_0, script hide lfo3_0_p, script hide lfo3_1, script hide lfo3_1_p, script hide lfo3_2, script hide lfo3_2_p, script hide lfo3_3, script hide lfo3_3_p, script hide s-238, script hide lfo3_4, script hide lfo3_4_p, script hide s-241, script hide lfo4_0, script hide lfo4_0_p, script hide lfo4_1, script hide lfo4_1_p, script hide lfo4_2, script hide lfo4_2_p, script hide lfo4_3, script hide lfo4_3_p, script hide s-250, script hide lfo4_4, script hide lfo4_4_p, script hide s-253, script hide lfo5_0, script hide lfo5_0_p, script hide lfo5_1, script hide lfo5_1_p, script hide lfo5_2, script hide lfo5_2_p, script hide lfo5_3, script hide lfo5_3_p, script hide s-262, script hide lfo5_4, script hide lfo5_4_p, script hide s-265"
                }
              },
              {
                "box": {
                  "id": "s-268",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    330,
                    70,
                    155,
                    22
                  ],
                  "text": "script hide lfo1_0, script hide lfo1_0_p, script hide lfo1_1, script hide lfo1_1_p, script hide lfo1_2, script hide lfo1_2_p, script hide lfo1_3, script hide lfo1_3_p, script hide s-214, script hide lfo1_4, script hide lfo1_4_p, script hide s-217, script hide lfo2_0, script hide lfo2_0_p, script hide lfo2_1, script hide lfo2_1_p, script hide lfo2_2, script hide lfo2_2_p, script hide lfo2_3, script hide lfo2_3_p, script hide s-226, script hide lfo2_4, script hide lfo2_4_p, script hide s-229, script show lfo3_0, script show lfo3_0_p, script show lfo3_1, script show lfo3_1_p, script show lfo3_2, script show lfo3_2_p, script show lfo3_3, script show lfo3_3_p, script show s-238, script show lfo3_4, script show lfo3_4_p, script show s-241, script hide lfo4_0, script hide lfo4_0_p, script hide lfo4_1, script hide lfo4_1_p, script hide lfo4_2, script hide lfo4_2_p, script hide lfo4_3, script hide lfo4_3_p, script hide s-250, script hide lfo4_4, script hide lfo4_4_p, script hide s-253, script hide lfo5_0, script hide lfo5_0_p, script hide lfo5_1, script hide lfo5_1_p, script hide lfo5_2, script hide lfo5_2_p, script hide lfo5_3, script hide lfo5_3_p, script hide s-262, script hide lfo5_4, script hide lfo5_4_p, script hide s-265"
                }
              },
              {
                "box": {
                  "id": "s-269",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    490,
                    70,
                    155,
                    22
                  ],
                  "text": "script hide lfo1_0, script hide lfo1_0_p, script hide lfo1_1, script hide lfo1_1_p, script hide lfo1_2, script hide lfo1_2_p, script hide lfo1_3, script hide lfo1_3_p, script hide s-214, script hide lfo1_4, script hide lfo1_4_p, script hide s-217, script hide lfo2_0, script hide lfo2_0_p, script hide lfo2_1, script hide lfo2_1_p, script hide lfo2_2, script hide lfo2_2_p, script hide lfo2_3, script hide lfo2_3_p, script hide s-226, script hide lfo2_4, script hide lfo2_4_p, script hide s-229, script hide lfo3_0, script hide lfo3_0_p, script hide lfo3_1, script hide lfo3_1_p, script hide lfo3_2, script hide lfo3_2_p, script hide lfo3_3, script hide lfo3_3_p, script hide s-238, script hide lfo3_4, script hide lfo3_4_p, script hide s-241, script show lfo4_0, script show lfo4_0_p, script show lfo4_1, script show lfo4_1_p, script show lfo4_2, script show lfo4_2_p, script show lfo4_3, script show lfo4_3_p, script show s-250, script show lfo4_4, script show lfo4_4_p, script show s-253, script hide lfo5_0, script hide lfo5_0_p, script hide lfo5_1, script hide lfo5_1_p, script hide lfo5_2, script hide lfo5_2_p, script hide lfo5_3, script hide lfo5_3_p, script hide s-262, script hide lfo5_4, script hide lfo5_4_p, script hide s-265"
                }
              },
              {
                "box": {
                  "id": "s-270",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    650,
                    70,
                    155,
                    22
                  ],
                  "text": "script hide lfo1_0, script hide lfo1_0_p, script hide lfo1_1, script hide lfo1_1_p, script hide lfo1_2, script hide lfo1_2_p, script hide lfo1_3, script hide lfo1_3_p, script hide s-214, script hide lfo1_4, script hide lfo1_4_p, script hide s-217, script hide lfo2_0, script hide lfo2_0_p, script hide lfo2_1, script hide lfo2_1_p, script hide lfo2_2, script hide lfo2_2_p, script hide lfo2_3, script hide lfo2_3_p, script hide s-226, script hide lfo2_4, script hide lfo2_4_p, script hide s-229, script hide lfo3_0, script hide lfo3_0_p, script hide lfo3_1, script hide lfo3_1_p, script hide lfo3_2, script hide lfo3_2_p, script hide lfo3_3, script hide lfo3_3_p, script hide s-238, script hide lfo3_4, script hide lfo3_4_p, script hide s-241, script hide lfo4_0, script hide lfo4_0_p, script hide lfo4_1, script hide lfo4_1_p, script hide lfo4_2, script hide lfo4_2_p, script hide lfo4_3, script hide lfo4_3_p, script hide s-250, script hide lfo4_4, script hide lfo4_4_p, script hide s-253, script show lfo5_0, script show lfo5_0_p, script show lfo5_1, script show lfo5_1_p, script show lfo5_2, script show lfo5_2_p, script show lfo5_3, script show lfo5_3_p, script show s-262, script show lfo5_4, script show lfo5_4_p, script show s-265"
                }
              },
              {
                "box": {
                  "id": "s-271",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "patching_rect": [
                    400,
                    10,
                    56,
                    22
                  ],
                  "text": "loadbang"
                }
              },
              {
                "box": {
                  "id": "s-272",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    400,
                    35,
                    36,
                    22
                  ],
                  "text": "int 0"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-203",
                    0
                  ],
                  "destination": [
                    "s-205",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-206",
                    0
                  ],
                  "destination": [
                    "s-207",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-207",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-208",
                    0
                  ],
                  "destination": [
                    "s-209",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-209",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-210",
                    0
                  ],
                  "destination": [
                    "s-211",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-211",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-212",
                    0
                  ],
                  "destination": [
                    "s-213",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-213",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-215",
                    0
                  ],
                  "destination": [
                    "s-216",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-216",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-218",
                    0
                  ],
                  "destination": [
                    "s-219",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-219",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-220",
                    0
                  ],
                  "destination": [
                    "s-221",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-221",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-222",
                    0
                  ],
                  "destination": [
                    "s-223",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-223",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-224",
                    0
                  ],
                  "destination": [
                    "s-225",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-225",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-227",
                    0
                  ],
                  "destination": [
                    "s-228",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-228",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-230",
                    0
                  ],
                  "destination": [
                    "s-231",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-231",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-232",
                    0
                  ],
                  "destination": [
                    "s-233",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-233",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-234",
                    0
                  ],
                  "destination": [
                    "s-235",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-235",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-236",
                    0
                  ],
                  "destination": [
                    "s-237",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-237",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-239",
                    0
                  ],
                  "destination": [
                    "s-240",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-240",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-242",
                    0
                  ],
                  "destination": [
                    "s-243",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-243",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-244",
                    0
                  ],
                  "destination": [
                    "s-245",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-245",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-246",
                    0
                  ],
                  "destination": [
                    "s-247",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-247",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-248",
                    0
                  ],
                  "destination": [
                    "s-249",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-249",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-251",
                    0
                  ],
                  "destination": [
                    "s-252",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-252",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-254",
                    0
                  ],
                  "destination": [
                    "s-255",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-255",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-256",
                    0
                  ],
                  "destination": [
                    "s-257",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-257",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-258",
                    0
                  ],
                  "destination": [
                    "s-259",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-259",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-260",
                    0
                  ],
                  "destination": [
                    "s-261",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-261",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-263",
                    0
                  ],
                  "destination": [
                    "s-264",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-264",
                    0
                  ],
                  "destination": [
                    "s-202",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-205",
                    0
                  ],
                  "destination": [
                    "s-266",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-266",
                    0
                  ],
                  "destination": [
                    "s-204",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-205",
                    1
                  ],
                  "destination": [
                    "s-267",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-267",
                    0
                  ],
                  "destination": [
                    "s-204",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-205",
                    2
                  ],
                  "destination": [
                    "s-268",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-268",
                    0
                  ],
                  "destination": [
                    "s-204",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-205",
                    3
                  ],
                  "destination": [
                    "s-269",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-269",
                    0
                  ],
                  "destination": [
                    "s-204",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-205",
                    4
                  ],
                  "destination": [
                    "s-270",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-270",
                    0
                  ],
                  "destination": [
                    "s-204",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-271",
                    0
                  ],
                  "destination": [
                    "s-272",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-272",
                    0
                  ],
                  "destination": [
                    "s-205",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            750,
            520,
            784,
            116
          ],
          "varname": "panel_mix",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-273",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-274",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    60,
                    10
                  ],
                  "text": "MIXER",
                  "fontsize": 9,
                  "presentation": 1,
                  "presentation_rect": [
                    8,
                    4,
                    60,
                    10
                  ],
                  "textcolor": [
                    0.8,
                    0.8,
                    0.8,
                    1
                  ],
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "s-275",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    120,
                    10
                  ],
                  "text": "— ANALOG —",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    192,
                    20,
                    120,
                    10
                  ],
                  "textcolor": [
                    0.55,
                    0.55,
                    0.55,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-276",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    120,
                    10
                  ],
                  "text": "— DIGITAL —",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    420,
                    20,
                    120,
                    10
                  ],
                  "textcolor": [
                    0.55,
                    0.55,
                    0.55,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-277",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    192,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_44",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Osc1 Analog",
                      "parameter_shortname": "Mix O1A",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 168,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    192,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-278",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    192,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 44"
                }
              },
              {
                "box": {
                  "id": "s-279",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    249,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_45",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Osc2 Analog",
                      "parameter_shortname": "Mix O2A",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 169,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    249,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-280",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    249,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 45"
                }
              },
              {
                "box": {
                  "id": "s-281",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    306,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_46",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Osc3 Analog",
                      "parameter_shortname": "Mix O3A",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 170,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    306,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-282",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    306,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 46"
                }
              },
              {
                "box": {
                  "id": "s-283",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    363,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_47",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Noise",
                      "parameter_shortname": "Mix Noise",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 171,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    363,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-284",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    363,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 47"
                }
              },
              {
                "box": {
                  "id": "s-285",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    420,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_48",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Osc1 Digital",
                      "parameter_shortname": "Mix O1D",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 172,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    420,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-286",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    420,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 48"
                }
              },
              {
                "box": {
                  "id": "s-287",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    477,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_49",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Osc2 Digital",
                      "parameter_shortname": "Mix O2D",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 173,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    477,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-288",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    477,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 49"
                }
              },
              {
                "box": {
                  "id": "s-289",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    534,
                    30,
                    41,
                    48
                  ],
                  "varname": "mix_50",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Mixer Osc3 Digital",
                      "parameter_shortname": "Mix O3D",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 174,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    534,
                    30,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-290",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    534,
                    83,
                    80,
                    22
                  ],
                  "text": "prepend cc 50"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-277",
                    0
                  ],
                  "destination": [
                    "s-278",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-278",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-279",
                    0
                  ],
                  "destination": [
                    "s-280",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-280",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-281",
                    0
                  ],
                  "destination": [
                    "s-282",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-282",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-283",
                    0
                  ],
                  "destination": [
                    "s-284",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-284",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-285",
                    0
                  ],
                  "destination": [
                    "s-286",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-286",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-287",
                    0
                  ],
                  "destination": [
                    "s-288",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-288",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-289",
                    0
                  ],
                  "destination": [
                    "s-290",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-290",
                    0
                  ],
                  "destination": [
                    "s-273",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "bpatcher",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            870,
            520,
            784,
            116
          ],
          "varname": "panel_mod",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              0,
              0,
              784,
              116
            ],
            "openinpresentation": 1,
            "default_fontsize": 10,
            "boxes": [
              {
                "box": {
                  "id": "s-291",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    10,
                    5,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-292",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    400,
                    500,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "s-293",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    100,
                    10
                  ],
                  "text": "MODULATION",
                  "fontsize": 9,
                  "presentation": 1,
                  "presentation_rect": [
                    8,
                    4,
                    100,
                    10
                  ],
                  "textcolor": [
                    0.8,
                    0.8,
                    0.8,
                    1
                  ],
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "s-294",
                  "maxclass": "live.dial",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    20,
                    22,
                    41,
                    48
                  ],
                  "varname": "mod_1",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Target Y Value",
                      "parameter_shortname": "ModY Val",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 176,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    20,
                    22,
                    41,
                    48
                  ]
                }
              },
              {
                "box": {
                  "id": "s-295",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    20,
                    75,
                    80,
                    22
                  ],
                  "text": "prepend cc 1"
                }
              },
              {
                "box": {
                  "id": "s-296",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    48,
                    10
                  ],
                  "text": "Sustain",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    77,
                    24,
                    48,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-297",
                  "maxclass": "live.toggle",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    89,
                    36,
                    15,
                    15
                  ],
                  "varname": "mod_64",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Sustain (Hold)",
                      "parameter_shortname": "Sustain",
                      "parameter_type": 0,
                      "parameter_mmax": 127,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 177,
                      "parameter_initial_enable": 1,
                      "parameter_initial": [
                        0
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    89,
                    36,
                    15,
                    15
                  ]
                }
              },
              {
                "box": {
                  "id": "s-298",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    77,
                    56,
                    80,
                    22
                  ],
                  "text": "prepend cc 64"
                }
              },
              {
                "box": {
                  "id": "s-299",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    52,
                    10
                  ],
                  "text": "Target X",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    134,
                    24,
                    52,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-300",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    134,
                    36,
                    64,
                    14
                  ],
                  "varname": "mod_116",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Target X Select",
                      "parameter_shortname": "ModX Sel",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 178,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    134,
                    36,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-301",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    134,
                    56,
                    80,
                    22
                  ],
                  "text": "prepend cc 116"
                }
              },
              {
                "box": {
                  "id": "s-302",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    52,
                    10
                  ],
                  "text": "Target Y",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    214,
                    24,
                    52,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-303",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    214,
                    36,
                    64,
                    14
                  ],
                  "varname": "mod_117",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Target Y Select",
                      "parameter_shortname": "ModY Sel",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 179,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    214,
                    36,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-304",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    214,
                    56,
                    80,
                    22
                  ],
                  "text": "prepend cc 117"
                }
              },
              {
                "box": {
                  "id": "s-305",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    0,
                    0,
                    52,
                    10
                  ],
                  "text": "Target Z",
                  "fontsize": 8,
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    24,
                    52,
                    10
                  ],
                  "textcolor": [
                    0.65,
                    0.65,
                    0.65,
                    1
                  ],
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "s-306",
                  "maxclass": "live.menu",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "",
                    "float"
                  ],
                  "patching_rect": [
                    294,
                    36,
                    64,
                    14
                  ],
                  "varname": "mod_118",
                  "parameter_enable": 1,
                  "saved_attribute_attributes": {
                    "valueof": {
                      "parameter_longname": "Target Z Select",
                      "parameter_shortname": "ModZ Sel",
                      "parameter_type": 2,
                      "parameter_mmax": 1,
                      "parameter_mmin": 0,
                      "parameter_unitstyle": 0,
                      "parameter_linknames": 1,
                      "parameter_order": 180,
                      "parameter_enum": [
                        "None",
                        "Pitch",
                        "AMP",
                        "Cutoff",
                        "Resonance",
                        "FM Osc1",
                        "FM Osc2",
                        "FM Filter",
                        "Pulse Width",
                        "Wavetable All",
                        "Wavetable D1",
                        "Wavetable D2",
                        "Wavetable D3",
                        "A Osc1 Freq",
                        "A Osc2 Freq",
                        "A Osc3 Freq",
                        "D Osc1 Freq",
                        "D Osc2 Freq",
                        "D Osc3 Freq",
                        "Noise Color",
                        "A Osc1 Mix",
                        "A Osc2 Mix",
                        "A Osc3 Mix",
                        "D Osc1 Mix",
                        "D Osc2 Mix",
                        "D Osc3 Mix",
                        "Noise Mix",
                        "LFO1 Rate",
                        "LFO2 Rate",
                        "LFO3 Rate",
                        "LFO4 Rate",
                        "LFO5 Rate",
                        "LFO1 Wave",
                        "LFO2 Wave",
                        "LFO3 Wave",
                        "LFO4 Wave",
                        "LFO5 Wave"
                      ]
                    }
                  },
                  "presentation": 1,
                  "presentation_rect": [
                    294,
                    36,
                    64,
                    14
                  ]
                }
              },
              {
                "box": {
                  "id": "s-307",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    294,
                    56,
                    80,
                    22
                  ],
                  "text": "prepend cc 118"
                }
              },
              {
                "box": {
                  "id": "s-308",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 4,
                  "outlettype": [
                    "",
                    "",
                    "",
                    ""
                  ],
                  "patching_rect": [
                    10,
                    40,
                    250,
                    22
                  ],
                  "text": "route setaftertouch setpitchbend setcc"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "s-294",
                    0
                  ],
                  "destination": [
                    "s-295",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-295",
                    0
                  ],
                  "destination": [
                    "s-292",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-297",
                    0
                  ],
                  "destination": [
                    "s-298",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-298",
                    0
                  ],
                  "destination": [
                    "s-292",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-300",
                    0
                  ],
                  "destination": [
                    "s-301",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-301",
                    0
                  ],
                  "destination": [
                    "s-292",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-303",
                    0
                  ],
                  "destination": [
                    "s-304",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-304",
                    0
                  ],
                  "destination": [
                    "s-292",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-306",
                    0
                  ],
                  "destination": [
                    "s-307",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-307",
                    0
                  ],
                  "destination": [
                    "s-292",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "s-291",
                    0
                  ],
                  "destination": [
                    "s-308",
                    0
                  ]
                }
              }
            ]
          },
          "embed": 1,
          "bgmode": 0,
          "border": 0,
          "clickthrough": 0,
          "offset": [
            0,
            0
          ],
          "presentation": 1,
          "presentation_rect": [
            131,
            52,
            784,
            116
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            30,
            560,
            84,
            22
          ],
          "text": "prepend mode"
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            129,
            560,
            92,
            22
          ],
          "text": "prepend length"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            236,
            560,
            80,
            22
          ],
          "text": "prepend root"
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            331,
            560,
            86,
            22
          ],
          "text": "prepend scale"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-2",
            0
          ],
          "destination": [
            "obj-3",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2",
            1
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2",
            2
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2",
            3
          ],
          "destination": [
            "obj-5",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2",
            4
          ],
          "destination": [
            "obj-6",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1",
            0
          ],
          "destination": [
            "obj-7",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1",
            0
          ],
          "destination": [
            "obj-8",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-8",
            0
          ],
          "destination": [
            "obj-9",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-8",
            1
          ],
          "destination": [
            "obj-10",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-8",
            2
          ],
          "destination": [
            "obj-11",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-12",
            0
          ],
          "destination": [
            "obj-13",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-13",
            0
          ],
          "destination": [
            "obj-14",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            2
          ],
          "destination": [
            "obj-16",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            1
          ],
          "destination": [
            "obj-17",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            1
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-18",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-18",
            1
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-19",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-19",
            1
          ],
          "destination": [
            "obj-20",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-27",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-27",
            0
          ],
          "destination": [
            "obj-28",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-28",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-28",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-30",
            0
          ],
          "destination": [
            "obj-31",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-31",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-33",
            0
          ],
          "destination": [
            "obj-34",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-34",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-39",
            0
          ],
          "destination": [
            "obj-40",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-19",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-43",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-44",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-44",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-16",
            6
          ],
          "destination": [
            "obj-45",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-19",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-46",
            0
          ],
          "destination": [
            "obj-48",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-48",
            0
          ],
          "destination": [
            "obj-19",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            0
          ],
          "destination": [
            "obj-51",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            0
          ],
          "destination": [
            "obj-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-52",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            1
          ],
          "destination": [
            "obj-53",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-53",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            2
          ],
          "destination": [
            "obj-54",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-54",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            3
          ],
          "destination": [
            "obj-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            4
          ],
          "destination": [
            "obj-56",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            5
          ],
          "destination": [
            "obj-57",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            6
          ],
          "destination": [
            "obj-58",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-58",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            7
          ],
          "destination": [
            "obj-59",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-51",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-68",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-69",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            0
          ],
          "destination": [
            "obj-14",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            1
          ],
          "destination": [
            "obj-70",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-70",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            2
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            3
          ],
          "destination": [
            "obj-72",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            4
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            0
          ],
          "destination": [
            "obj-69",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-69",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-69",
            0
          ]
        }
      }
    ],
    "latency": 0,
    "description": "",
    "digest": "",
    "tags": "",
    "project": {
      "version": 1,
      "creationdate": 1777451113,
      "modificationdate": 1777451113,
      "viewrect": [
        0,
        0,
        300,
        500
      ],
      "autoorganize": 1,
      "hideprojectwindow": 1,
      "showdependencies": 1,
      "autolocalize": 0,
      "contents": {
        "patchers": {}
      },
      "layout": {},
      "searchpath": {},
      "detailsvisible": 0,
      "amxdtype": 1835887981,
      "readonly": 0,
      "devpathtype": 0,
      "devpath": ".",
      "sortmode": 0,
      "viewmode": 0
    },
    "parameters": {
      "parameterbanks": {
        "0": {
          "index": 0,
          "name": "",
          "parameters": [
            "-",
            "-",
            "-",
            "-",
            "-",
            "-",
            "-",
            "-"
          ]
        }
      }
    },
    "dependency_cache": [
      {
        "name": "medusa-sequencer-engine.js",
        "bootpath": ".",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "medusa-grid-ui.js",
        "bootpath": ".",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "medusa-param-editor.js",
        "bootpath": ".",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "medusa-pattern-storage.js",
        "bootpath": ".",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "medusa-cc-map.json",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "medusa-scales.json",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "medusa-midi-monitor.js",
        "bootpath": ".",
        "type": "TEXT",
        "implicit": 1
      }
    ],
    "autosave": 0,
    "styles": []
  }
}