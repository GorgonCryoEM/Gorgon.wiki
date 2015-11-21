:warning: **Under Construction**

---

# Getting Started
Gorgon project is maintained under version control, [Git](https://git-scm.com/), and is hosted on [GitHub](https://github.com/GorgonCryoEM/Gorgon). In order to contribute to Gorgon development or to be added as a team member or outside collaborator, you will need a [GitHub](https://github.com/) account.

1. GitHub account setup.
  * Get a GitHub account.
  * Upload your SSH public key to your GitHub account. More details [here](https://help.github.com/articles/which-remote-url-should-i-use/) and [here](https://help.github.com/articles/why-is-git-always-asking-for-my-password/).
1. Get the code.
  1. Clone.
    * Via **ssh:** `git clone --recursive git@github.com:GorgonCryoEM/Gorgon.git` **or**
    * Via **https:** `git clone --recursive https://github.com/GorgonCryoEM/Gorgon.git`
  1. Update.

    ```
    git fetch
    git pull
    git submodule update --init
    ```
1. Setup branches.
  * Checkout and track branch `develop`.

    ```
    git checkout -t origin/develop
    ```
  * Always branch off `develop`. Use an appropriate name for `topic-branch`.

    ```
    git checkout -b topic-branch develop
    ```
1. Do some work :clock1030: ..... :factory:, .... let your inspirations out ...... :performing_arts: ...... :clock11: ..... :dizzy_face: ...... :clock1: ...... :sleepy:.
1. Share with the world, [more details](https://help.github.com/articles/pushing-to-a-remote/).

    ```
    git push origin topic-branch
    ```
1. [Make a pull request.](https://github.com/GorgonCryoEM/Gorgon/pulls)
  * Choose ``develop`` as the **base** branch.
  * Choose your ``topic-branch`` as the **compare** branch.
1. [More help...](https://help.github.com/categories/managing-remotes/)



# Contribution After Initial Setup

1. Update `develop` branch, assuming it exists.

    ```
    git checkout develop
    git fetch
    git pull
    ```
1. Branch off `develop`. Use an appropriate name for `topic-branch`.

    ```
    git checkout -b topic-branch develop
    ```
1. Do some work.
1. Push your changes.

    ```
    git push origin topic-branch
    ```
1. [Make a pull request.](https://github.com/GorgonCryoEM/Gorgon/pulls)
  * Choose ``develop`` as the **base** branch.
  * Choose your ``topic-branch`` as the **compare** branch.

---

Some resources on [GitHub](https://help.github.com/):
* [Bootcamp](https://help.github.com/categories/bootcamp)
* [Setup](https://help.github.com/categories/setup)
* [Using Git](https://help.github.com/categories/using-git)
* [Managing email preferences](https://help.github.com/categories/managing-email-preferences)