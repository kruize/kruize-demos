# Replace the headers in the CSV file using a regular expression
# macOS sed requires '' after -i; GNU sed accepts it as a no-op backup suffix when empty.
SED_INPLACE=(sed -i)
if [[ "$(uname)" == "Darwin" ]]; then
	SED_INPLACE=(sed -i '')
fi
"${SED_INPLACE[@]}" 's/sum_container/container_sum/g' "$1"
"${SED_INPLACE[@]}" 's/avg_container/container_avg/g' "$1"
"${SED_INPLACE[@]}" 's/min_container/container_min/g' "$1"
"${SED_INPLACE[@]}" 's/max_container/container_max/g' "$1"
"${SED_INPLACE[@]}" 's/mem_rss/mem_rss_usage/g' "$1"
"${SED_INPLACE[@]}" 's/mem_/memory_/g' "$1"
"${SED_INPLACE[@]}" 's/interval_start/start_timestamp/g' "$1"
"${SED_INPLACE[@]}" 's/interval_end/end_timestamp/g' "$1"

