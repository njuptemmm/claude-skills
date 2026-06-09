"""解析 codefun2000.com 题目 URL，提取题目编号 P{数字}。"""
import sys
import re


def parse(url: str) -> str:
    """返回题目编号如 P1556，无法识别时返回空字符串。"""
    match = re.search(r'codefun2000\.com/ide/(P\d+)', url)
    return match.group(1) if match else ""


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python parse_url.py <URL>", file=sys.stderr)
        sys.exit(1)
    result = parse(sys.argv[1])
    if not result:
        print(f"Error: 无法从 URL 中提取题目编号: {sys.argv[1]}", file=sys.stderr)
        sys.exit(1)
    print(result)
