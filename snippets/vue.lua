local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("vue", {
    s("vbase", {
        t({
            "<script setup>",
            "",
            "</script>",
            "",
            "",
            "<template>",
            "",
            "</template>",
            "",
            "",
            "<style scoped lang=\"scss\">",
            "",
            "</style>",
        }),
        i(1),
    }),
})
