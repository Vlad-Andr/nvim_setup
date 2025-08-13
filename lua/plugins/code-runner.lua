return {
  {
    "CRAG666/code_runner.nvim",
    cmd = "RunCode",
    keys = {
      { "<leader>rr", ":RunCode<CR>", desc = "Run Code" },
      { "<leader>rc", ":RunClose<CR>", desc = "Close Runner" },
    },
    config = function()
      require('code_runner').setup({
        -- Choose default mode. can be "float" or "tab" or "toggleterm" or "buf"
        mode = "toggleterm",

        -- Focus on runner window after running code
        focus = true,

        -- Start in insert mode
        startinsert = false,

        -- File types and their run commands
        filetype = {
          go = "go run $file",
          python = "python3 $file",
          java = "cd $dir && javac $fileName && java $fileNameWithoutExt",
          lua = "lua $file",
          sh = "bash $file",
          cpp = "cd $dir && g++ $file -o $fileNameWithoutExt && ./$fileNameWithoutExt",
          c = "cd $dir && gcc $file -o $fileNameWithoutExt && ./$fileNameWithoutExt",
        },

        -- Project-level commands (for when you're in project root)
        project = {
          ["go.mod"] = "go run .",
          ["pom.xml"] = "mvn compile exec:java",
          ["build.gradle"] = "./gradlew run",
        },
      })
    end,
  },
}

