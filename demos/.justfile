default:
    just -l

common_dir := source_dir() + "/files"
hello1 := common_dir + "/hello1.txt" 
hello2 := common_dir + "/hello2.txt" 
hello3 := common_dir + "/hello3.txt" 
demo-1-dir := source_dir() + "/1-patch-files"
demo-2-dir := source_dir() + "/2-cherry-pick"
demo-3-dir := source_dir() + "/3-cherry-pick-conflicts"
demo-4-dir := source_dir() + "/4-fast-forward-pull"
demo-5-dir := source_dir() + "/5-fast-forward-merge"
demo-6-dir := source_dir() + "/6-merge"
demo-7-dir := source_dir() + "/7-merge-conflict"
demo-8-dir := source_dir() + "/8-rebase"
demo-9-dir := source_dir() + "/9-rebase-actions"
demo-10-dir := source_dir() + "/10-reset"

all: demo-1 demo-2 demo-3 demo-4 demo-5 demo-6 demo-7 demo-8 demo-9 demo-10

demo-1:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-1-dir}}
    mkdir {{demo-1-dir}}    

    cd {{demo-1-dir}} && git init
    
    cat {{hello1}} > file.txt
    git add . && git commit -m "initial"
    
    cat {{hello2}} > file.txt

demo-2:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-2-dir}}
    mkdir {{demo-2-dir}}    

    cd {{demo-2-dir}} && git init
    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"
    
    git checkout -b my-branch
    git commit --allow-empty -m "M1"
    cat {{hello2}} > file.txt
    git add . && git commit -m "M2"

    git checkout main
    git checkout -b colleague-branch
    git commit --allow-empty -m "C1"
    echo 'Secret API Key' > secret.txt
    git add . && git commit -m "C2"

    git checkout my-branch


demo-3:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-3-dir}}
    mkdir {{demo-3-dir}}    

    cd {{demo-3-dir}} && git init
    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"
    
    git checkout -b my-branch
    git commit --allow-empty -m "M1"
    cat {{hello2}} > file.txt
    git add . && git commit -m "M2"

    git checkout main
    git checkout -b colleague-branch
    git commit --allow-empty -m "C1"
    cat {{hello3}} > file.txt
    echo 'Secret API Key' > secret.txt
    git add . && git commit -m "C2"

    git checkout my-branch

demo-4:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-4-dir}}
    mkdir {{demo-4-dir}}    

    cd {{demo-4-dir}}
    mkdir server && cd server && git init --bare && cd ..
    git clone ./server ./you
    git clone ./server ./coworker

    cd you

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"

    git push

    cd ../coworker

    git pull

    echo 'Random' > random_file1.txt
    git add . && git commit -m "A3"
    echo 'Anti-Random' > random_file1.txt
    echo 'Random' > random_file2.txt
    git add . && git commit -m "A4"

    git push

    cd ../you


demo-5:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-5-dir}}
    mkdir {{demo-5-dir}}    

    cd {{demo-5-dir}} && git init

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"

    git checkout -b feature

    echo 'Random' > random_file1.txt
    git add . && git commit -m "A3"
    echo 'Anti-Random' > random_file1.txt
    echo 'Random' > random_file2.txt
    git add . && git commit -m "A4"

    git checkout main

demo-6:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-6-dir}}
    mkdir {{demo-6-dir}}    

    cd {{demo-6-dir}} && git init

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"

    git checkout -b feature

    echo 'Random' > random_file1.txt
    git add . && git commit -m "M3"
    echo 'Anti-Random' > random_file1.txt
    echo 'Random' > random_file2.txt
    git add . && git commit -m "M2"

    git checkout main
    git commit --allow-empty -m "A3"
    git commit --allow-empty -m "A4"

demo-7:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-7-dir}}
    mkdir {{demo-7-dir}}    

    cd {{demo-7-dir}} && git init

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"

    git checkout -b feature

    git commit --allow-empty -m "M1"
    cat {{hello2}} > file.txt
    git add . && git commit -m "M2"

    git checkout main
    git commit --allow-empty -m "A3"
    cat {{hello3}} > file.txt
    git add . && git commit -m "A4"

demo-8:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-8-dir}}
    mkdir {{demo-8-dir}}    

    cd {{demo-8-dir}} && git init

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"

    git checkout -b feature

    git commit --allow-empty -m "M1"
    echo 'My API Key' > secret.txt
    git add . && git commit -m "M2"

    git checkout main
    cat {{hello3}} > file.txt
    git add . && git commit -m "A3"

    git checkout feature

demo-9:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-9-dir}}
    mkdir {{demo-9-dir}}    

    cd {{demo-9-dir}} && git init

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"

    git checkout -b feature

    echo 'Rust' > best_language.txt
    git add . && git commit -m "M1"
    echo 'My API Key' > secret.txt
    git add . && git commit -m "M2"
    echo 'My API Key 2' > secret.txt
    git add . && git commit -m "M3"
    echo 'Embassy' > embedded_framework.txt
    git add . && git commit -m "M4"

    git checkout main
    cat {{hello3}} > file.txt
    git add . && git commit -m "A3"

    git checkout feature

demo-10:
    #!/usr/bin/env bash

    set -euo pipefail

    rm -rf {{demo-10-dir}}
    mkdir {{demo-10-dir}}    

    cd {{demo-10-dir}}
    mkdir server && cd server && git init --bare && cd ..
    git clone ./server ./you

    cd you

    cat {{hello1}} > file.txt
    git add . && git commit -m "A1"
    git commit --allow-empty -m "A2"
    git commit --allow-empty -m "A3"

    git push

    cat {{hello2}} > file.txt
    echo 'API Key' > secret.txt

clean:
    rm -rf {{demo-1-dir}}
    rm -rf {{demo-2-dir}}
    rm -rf {{demo-3-dir}}
    rm -rf {{demo-4-dir}}
    rm -rf {{demo-5-dir}}
    rm -rf {{demo-6-dir}}
    rm -rf {{demo-7-dir}}
    rm -rf {{demo-8-dir}}
    rm -rf {{demo-9-dir}}
    rm -rf {{demo-10-dir}}
