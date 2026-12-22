import sys

sys.dont_write_bytecode = True

import check_direct
import check_tree


if __name__ == "__main__":
    check_direct.main()
    check_tree.main()
