Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596138;
	b=gGNw3mY3UbiPFZl3mrVkyrj3tdJwRwPjqpbc6sRoG8qrW/y6gUb+6lS7kri4m4HAAJCj
	 YOdUJeaQTOLWZQlzGohaCAF3kEw8MQ49TB56MDTfdIoqJvk7W7MHo1fromsR0cTqOm2xp
	 +F0pRDbMJMNJlw6DWuMNvQWWfFDU0+mlYXyWdlsotwRwJdrQbznJ5os3teIofaWMW0b+Z
	 D/ecqGelvNcjpKgauBN5gprkqXKtHgMFQkYSzCacHt0olPu4OCfVCxSxYyKDEteTyAbLC
	 pg2V2J9sSfQXtpi0f+mRAExgzacdzW1mrdYTZ+uD5ieDvleUbH/ZKJoLB0BuP+C1Qew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fzf7MM2C2FyEAR5jHxdeC6PpRKhqrmMaMDY8TtVMnck=;
	b=kK1Y0WLvXvjipywBosXL0REZRHOJ+8xjOwy1s2Yo+WD/vcw+RpYiNcg2NoN2DuMaTtik
	 ggpoIctsfs9M952sp2vW3b1+9LmomNTJdlrYZWClchrJMFVkC73D2AFqYi8gDM5nEvBJv
	 BYJHnz/v6S/EHeRbWK7EklUYbgsGj6IBCyeZccD8p28q0gxaYZYW0/Nnmchm1/eHko2g3
	 0R7qJZfgE87Cvw0ezmK/dxLNWVHpiDGGk8P2kKC6O86LQ2FZakE79HR1aBhv6nJmSnpmr
	 o34dRGrnTXC6x1YGPknd2vm5EZ8iiAAdDksw+9JJHYWrAkviKvwFzcUDavjDnTxt+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIvn6PTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C10D606A333;
	Fri, 18 Dec 2026 12:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIvn6PTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD00E1F000D9;
	Fri, 18 Dec 2026 12:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596138;
	bh=fzf7MM2C2FyEAR5jHxdeC6PpRKhqrmMaMDY8TtVMnck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QIvn6PTV3PnrC/gichoAEOVSdmTfQaoVnK6gTBzEPFOHnrhQieBWdQaVChKqYXXy5
	 v9pBjTqzxT7qoliCCn1OOa+d4RbebLN/+/uXdpdaGKeVfvrny0h3H836eXFzYexTyB
	 Q9OfDpjQxdIu6CDq8bzwsEKRgdF88PhcM3nCGXxrT9/anxnJFAqqu9mXN7fvSOzgbZ
	 36AkOO/osz2aakFIfi4X49Ru4MzR7HPYp7pjabkEu4hPBOEsiQ51osVwRj8mSZU46W
	 qhsCu74NutQp7ThY8yHXw+7CKQPydbpsTcD47TDOE/QIVrLaZ+wBA3bapQxmLYNtPI
	 UVDh1XSKSrWaA==
Message-ID: <sashiko-outbox-277567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Reply-To: sashiko-reviews@lists.linux.dev
To: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>, bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>, "Serge E. Hallyn" <serge@hallyn.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Ben Segall" <bsegall@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Ingo
 Molnar" <mingo@redhat.com>, "James Morris" <jmorris@namei.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Juri Lelli" <juri.lelli@redhat.com>, "K Prateek
 Nayak" <kprateek.nayak@amd.com>, "Kees Cook" <kees@kernel.org>, "Ketan
 Bhardwaj" <ketan@armoriq.io>, "Lorenzo Stoakes" <ljs@kernel.org>, "Mel
 Gorman" <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>, "Mike Rapoport" <rppt@kernel.org>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Zijlstra" <peterz@infradead.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Suren Baghdasaryan" <surenb@google.com>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Vlastimil
 Babka" <vbabka@kernel.org>
In-Reply-To: <20261218115947.11385-6-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-6-harisudhan@armoriq.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:15:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] kernel: unshare() and setns() call KAP directly instead of
  LSM hooks
- [Medium] kap: unshare(CLONE_NEWUSER) skips user:unshare and checks
  user:create
- [Medium] kap: data races on kap_task_state in unshare(), setns(), and
  bind
- [Medium] kap: non-atomic per-flag locking in
  kap_check_namespace_flags()
--

commit 60b451ec08bf8a36dfd6ad50e69d6e91a1069581
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

kernel: add KAP checks for unshare and setns

This commit adds direct calls to kap_check_namespace_flags() in
ksys_unshare() and SYSCALL_DEFINE2(setns) to enforce KAP authority checks
on namespace transitions.

> diff --git a/kernel/fork.c b/kernel/fork.c
> index eb198c8dfdc71..4216a2de3eb69 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c

[ ... ]

> @@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
>  			 current->fs !=3D current->real_fs);
> =20
>  	err =3D check_unshare_flags(unshare_flags);
> +	if (err)
> +		goto bad_unshare_out;
> +	err =3D kap_check_namespace_flags(unshare_flags, "unshare");
>  	if (err)
>  		goto bad_unshare_out;
>  	/*

[Severity: Medium]
Should ksys_unshare() and SYSCALL_DEFINE2(setns) go through generic
security_*() LSM hooks instead of calling kap_check_namespace_flags()
directly?

Hardcoding a KAP-specific call in core syscall paths breaks LSM layering
and prevents other security modules from stacking on unshare() and setns().

Bypassing LSM static-call dispatch also adds overhead whenever
CONFIG_SECURITY_KAP=3Dy, even if KAP is disabled at boot or the task is
unbound.  Because kap_check_namespace_flags() has no early readiness or
active-task check before its loop, every call iterates kap_namespaces[]
and formats target strings before kap_skip_current() returns 0.

[Severity: Medium]
Can unshare(CLONE_NEWUSER) silently bypass or break user:unshare policy
rules?

kap_check_namespace_flags() skips CLONE_NEWUSER whenever operation is not
"setns", deferring the check to unshare_userns() -> kap_userns_create(),
which checks "user:create" instead of "user:unshare":

security/kap/kap_lsm.c:kap_check_namespace_flags() {
    ...
		if (kap_namespaces[i].flag =3D=3D CLONE_NEWUSER &&
		    strcmp(operation, "setns"))
			continue;
    ...
}

Because Documentation/security/kap.rst documents namespace targets as
TYPE:OPERATION for unshare, an explicit allow rule for user:unshare fails
with -EACCES, while a broad allow paired with a deny for user:unshare
allows unshare(CLONE_NEWUSER).

On combined calls such as unshare(CLONE_NEWUSER | CLONE_NEWNS), this also
logs a namespace_allowed event for mount:unshare and allocates new_fs
before unshare_userns() later denies user:create.

> diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
> index 3fb1595a4a593..d41d7f5e94589 100644
> --- a/kernel/nsproxy.c
> +++ b/kernel/nsproxy.c

[ ... ]

> @@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
>  	if (err)
>  		goto out;
> =20
> +	err =3D kap_check_namespace_flags(flags, "setns");
> +	if (err)
> +		goto out;
> +
>  	err =3D prepare_nsset(flags, &nsset);
>  	if (err)
>  		goto out;

[Severity: Medium]
Are there data races on kap_task_state when a task is bound concurrently
with setns() or unshare()?

On setns(pidfd, flags), validate_nsset() -> ptrace_may_access() ->
kap_ptrace_target() reads active, epoch, and igroup_name of both tasks
without holding kap_lock, while kap_bind_pid_locked() sets active before
updating epoch and igroup_name:

CPU0 (setns pidfd)                    CPU1 (kap.procs write)
validate_nsset()                      kapfs_write()
  ptrace_may_access()                   spin_lock(&kap_lock)
    kap_ptrace_target()                 kap_bind_pid_locked()
                                          state->active =3D true;
      if (child_state->active)
        strcmp(..., igroup_name)  <-- torn read before epoch/name update
                                          state->epoch =3D igroup->epoch;
                                          strscpy(state->igroup_name, ...);

This can expose a stale epoch or partially copied igroup_name and produce
wrong same-igroup or igroup=3DNAME authorization decisions.  Acquiring
kap_lock in kap_ptrace_target(), as kap_task_alloc() already does, would
prevent the torn read.

Separately, kap_check_namespace_flags() in both setns() and ksys_unshare()
calls kap_current_task_active(), which reads state->active without
kap_lock or READ_ONCE(), racing with the plain store in
kap_bind_pid_locked().

[Severity: Medium]
Can a multi-flag setns() or unshare() be authorized across two different
authority snapshots?

kap_check_namespace_flags() acquires and releases kap_lock per flag inside
kap_check_current_target_emit().  Since kapfs_write() (KAP_FILE_AUTHORITY)
and same-epoch kap_install_locked() swap igroup->compiled without changing
igroup->epoch, an update can split one syscall across two policies:

CPU0 (setns pidfd, NEWUSER|NEWNET)    CPU1 (kap.authority write)
kap_check_namespace_flags()
  spin_lock(&kap_lock)
  check net:setns (Policy 1 allows)
  spin_unlock(&kap_lock)
                                      spin_lock(&kap_lock)
                                      igroup->compiled =3D policy2;
                                      spin_unlock(&kap_lock)
  spin_lock(&kap_lock)
  check user:setns (Policy 2 allows)  <-- split-policy pass
  spin_unlock(&kap_lock)
commit_nsset()

If Policy 1 allows net:setns while denying user:setns and Policy 2 does
the opposite, setns(pidfd, CLONE_NEWUSER | CLONE_NEWNET) succeeds even
though neither policy permits both.  Per-flag locking also logs
namespace_allowed events for earlier flags when a later flag fails.

Holding kap_lock across all flags evaluated for a single syscall would
make the check atomic and avoid repeated lock acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D5
