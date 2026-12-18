Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596055;
	b=bS8UrvASthRvKnsOuVkWxZnJbJPzwbwliqbaT0ORyRxOdQqr6Xg+1aJoRthdpNJVzpbi
	 nEV3bl83LoHl4+JCnfhy2S61pcJc1uIR69KseLHMZf3JV1ZY3ZBrYU+qqLJUhay0I3XKR
	 Ck0A8Wgvg9TiMK3AGfhwt7BGAhAT8eWrqYL+yVwfAZcIy4GsIKBeX/5eG+xQMBrhavQHp
	 y8YMmt9c2KZXlw28FPt57sOFXB40TbLxThqCqI3eJwMV5IHuvvV1wDbrADEwwXfDAbduE
	 VrZXbTP12C7y8IPrelTo6dfc18/lTb/JD7/5ZcqmgbbN4cGNa6VHgjlp6Jhm3egfU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/f+Be6q74jn63qNwSOsjyeE/jCeX2yaJmoyfhHjNVto=;
	b=I5tgqWkbPIPqUPG7tmatJ3+fWzEWTdu+nRpz5oEEwn2LXdk4UODNnpOfr1xLZMD187O8
	 qOfMckAdNiF5v/ITMJm3rpb9F1YQrAyZXfNAgFqQC/zg7/TssxXddQjf5DIzhzF+pS923
	 tt6xAMDNH30Wzjl2QYSbvt8vo/T3qN5moxB0qJnF044wSGlsB0GCjuRhtk7AQ0JEjEi4k
	 yfMLQ/91dwOP/dW+ntV/sSk61zsXQUE0hl3QH7CTLHRH2I7vnHMFtBt3YoxFobBVe/UoL
	 2GxlK5b9t0Qws9yh0Wq9g3M2RG2ppi5Oj+zyKIu0Q5sv3YbtK/QAQo7GbyqBz4RIjlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtHlqOsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F65606A32D;
	Fri, 18 Dec 2026 12:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtHlqOsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A985C1F000D9;
	Fri, 18 Dec 2026 12:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596054;
	bh=/f+Be6q74jn63qNwSOsjyeE/jCeX2yaJmoyfhHjNVto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtHlqOsnXo57jQcf9BaNYm1cMmk5xLC+paK0MxlOJ6O6G9xDoh1BC7dujEI9gqhMY
	 25vNfJEvuZYWzmJSg9fsvx+AEnBdrvyImfchP0LzPmogXoFRzQC471GeN7fycIFiaH
	 lHIk/8rFvSwZM4Cq+E4duhbiBO+vQK41jBVrK2mFvYTRrIg7ZeXszNmQoZHagCO05j
	 QdpKz6IeH25LlBGTwjExcWVK0HOB3S6CPelIr01dTT2CYFJ5aGnDwvSIxgs7vSaHGq
	 /eW4vmr3ABx67HVGenkXmvQ674Q5QZjoVy69tlzm5uStlKsy4Mr8i7YMu4idhzhY6Q
	 GasuD0Uxg1mNg==
Message-ID: <sashiko-outbox-277560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 1/6] docs: security: Describe the Kernel
 Assurance Plane design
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
In-Reply-To: <20261218115947.11385-2-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-2-harisudhan@armoriq.io>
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
Date: Fri, 18 Dec 2026 12:14:13 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] docs: kap: wall-clock Unix epoch in kap.expires_at allows
  clock rollback
- [Medium] docs: kap: raw PID binding in kap.procs has PID-reuse TOCTOU
  and read flaws
- [Medium] docs: kap: global non-init pidns scope of kap.default breaks
  unrelated tasks
- [Low] docs: kap: experimental RFC ABI and placeholder KernelVersion in
  ABI/testing
- [Low] docs: kap: inconsistent revoked-mode clearing rules across kap
  docs
- [Low] docs: kap: missing wire formats and pattern matching rules in
  kap docs
- [Low] docs: kap: equal-epoch writes silently clear revoked mode and
  ABI omits it
- [Low] docs: kap: motivating example contradicts uncovered sockets,
  UDP, and mmaps
- [Low] docs: kap: misstates clone hooks and describes direct core calls
  bypassing LSM
--

commit 2e605423b7c13303d9512b79e88176753ae6c03f
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

docs: security: Describe the Kernel Assurance Plane design

This commit adds design documentation for the Kernel Assurance Plane (KAP)
under Documentation/security/kap.rst, links it from the security index, and
documents the proposed securityfs control plane under
Documentation/ABI/testing/securityfs-kap.

> diff --git a/Documentation/ABI/testing/securityfs-kap b/Documentation/ABI=
/testing/securityfs-kap
> new file mode 100644
> index 0000000000000..066de0b9dab59
> --- /dev/null
> +++ b/Documentation/ABI/testing/securityfs-kap
> @@ -0,0 +1,111 @@
> +What:		/sys/kernel/security/kap/
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Kernel Assurance Plane control directory in securityfs.
> +		The ABI is experimental and intended for RFC review.

[Severity: Low]
Should an experimental, unfrozen RFC interface be placed under
Documentation/ABI/testing/?  Documentation/ABI/README reserves testing/ for
interfaces considered stable after main development is complete, and
Documentation/admin-guide/abi-testing.rst automatically publishes every file
there.

All entries also set KernelVersion to "RFC" instead of a kernel version or
omitting the optional field.  In addition, documenting kap.igfd here as a
single-line text status file conflicts with kap.rst reserving the name for
future igroup file descriptors.

> +
> +What:		/sys/kernel/security/kap/kap.default
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write "open" or "closed". When closed, a task
> +		outside the initial PID namespace that is bound to no igroup
> +		cannot start a program.

[Severity: Medium]
Won't scoping kap.default=3Dclosed to all tasks outside the initial PID
namespace break unrelated namespaced workloads on the host?  Containers,
systemd services with PrivatePIDs=3Dyes, and browser sandboxes that do not
participate in KAP would all have exec refused once closed mode is enabled.

It also misses the intended containment in two ways: an unbound worker in t=
he
initial PID namespace whose bind failed silently bypasses the check, and an
unbound task in a child PID namespace that forks without calling exec is
never blocked.  Scoping fail-closed enforcement to an explicit parent conte=
xt
or igroup hierarchy would avoid colliding with unrelated PID namespaces.

[ ... ]

> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.install
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Write the lineage root, authority epoch, optional expiry and
> +		transition, and the authority as one key=3Dvalue document in a
> +		single write. The fields commit together or not at all.

[Severity: Low]
Should the kap.install description note that a write clears revoked mode?
Documentation/security/kap.rst states that "Writing an epoch, or installing
authority, also clears revoked mode", while securityfs-kap mentions this si=
de
effect only under kap.authority_epoch.

In the implementation, kap_install_locked() clears igroup->revoked whereas
writing kap.authority leaves it unchanged, so both securityfs-kap and the
ambiguous "installing authority" phrasing in kap.rst should distinguish the
two files.

> +
> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.procs
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Write a pid to bind that process, with all of its threads,
> +		to the igroup. Reads return the pids written.

[Severity: Medium]
Can binding by raw numeric PID here race with process exit and PID reuse,
binding an unrelated process to the igroup?  A pidfd-based or spawn-time
attachment interface avoids that TOCTOU window.

The description also leaves unspecified which PID namespace the written (and
reported) PIDs are resolved in and what happens when re-binding a process
already in another igroup.  Finally, returning the PIDs written conflicts
with fork inheritance and task exit, since forked children are omitted while
exited (and potentially recycled) PIDs remain listed.

[ ... ]

> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.authority_epoch
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write the current authority epoch. A lower value is
> +		refused, and a write clears revoked mode. Bound tasks whose
> +		recorded epoch is stale fail KAP checks closed.

[Severity: Low]
Does allowing an equal-epoch write to clear revoked mode create a fail-open
hazard?  Because only a strictly lower epoch is refused and in-place
narrowing writes the current epoch, writing the same epoch to
kap.authority_epoch or kap.install silently un-revokes an igroup revoked via
kap.mode while already-bound tasks still match that epoch and immediately
regain access.

The kap.mode entry also omits that writes to kap.authority_epoch or
kap.install implicitly clear revoked mode.

> +
> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.authority
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write the authority document for the igroup, in a
> +		strict subset of JSON, with a "predicates" array, each predicate havin=
g a
> +		"kind" and "allow" and "deny" arrays of patterns. The
> +		Kernel Assurance Plane design document lists the kinds and
> +		how patterns match.

[Severity: Low]
Does Documentation/security/kap.rst actually specify the pattern-matching
rules referenced here?  The exec example in kap.rst uses a trailing "*"
wildcard whose semantics are never defined, and kap.rst groups exec with fi=
le
as directory-prefix matched even though kap_exec_match() matches exact paths
or trailing-"*" globs rather than directory prefixes.

Several other wire formats are also left unspecified: the accepted key names
and newline-delimited layout for kap.install, the required record format for
kap.transition (such as sequence:<u64>), and the remaining id fields under
the cred predicate kind.

> +
> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.expires_at
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write the authority expiry in seconds since the Unix
> +		epoch, or 0 for none. An expiry already in the past is
> +		refused. Once it passes, every check for the igroup fails
> +		closed.

[Severity: Medium]
Can a wall-clock step backward silently re-enable an expired fail-closed
igroup?  Evaluating kap.expires_at against Unix epoch seconds
(CLOCK_REALTIME) means an NTP adjustment, RTC correction, or VM snapshot
restore that moves the clock back can un-expire an igroup, while a forward
step can prematurely revoke active workloads.

Anchoring expiry to a monotonic clock such as CLOCK_BOOTTIME (or accepting a
relative TTL converted in-kernel) would prevent wall-clock changes from
reversing or corrupting expiration.

> diff --git a/Documentation/security/kap.rst b/Documentation/security/kap.=
rst
> new file mode 100644
> index 0000000000000..3dbc92b8078a6
> --- /dev/null
> +++ b/Documentation/security/kap.rst
> @@ -0,0 +1,341 @@

[ ... ]

> +From its next check, the already running O1 worker is held to the narrow=
er
> +authority. It cannot reach the cache or the network even though it could=
 a
> +moment ago, it was not asked to drop anything, it was not restarted, and=
 O2 is
> +unaffected. To revoke O1 instead, the controller raises O1's epoch; the =
bound
> +worker's epoch no longer matches the igroup's and its next check fails c=
losed.

[Severity: Low]
Does this motivating example overstate what in-place narrowing blocks?  The
Model section notes that net predicates mediate only connect() and do not
cover already-connected sockets, and descriptor predicates do not cover
already-established memory mappings, so the running O1 worker can still use=
 a
pre-existing TCP socket to the package registry or an existing mmap() of a
file in /package-cache after narrowing.

The net predicate limits also omit unconnected datagram sockets (UDP or raw=
),
which can send outbound packets via sendto() or sendmsg() without calling
connect().

[ ... ]

> +5. For namespace transitions through unshare, clone and setns, this seri=
es calls
> +   KAP directly. If the target tree has, or would accept, LSM hooks for =
those
> +   transitions, we would use them instead of calling KAP directly. Which
> +   existing or proposed hooks should we build on?

[Severity: Low]
Is this accurate for clone?  In the series implementation, clone namespace
transitions already use the existing task_alloc LSM hook (kap_task_alloc())
and CLONE_NEWUSER uses userns_create (kap_userns_create()); only
ksys_unshare() and setns() call KAP directly.

Calling KAP directly from core namespace syscalls bypasses LSM stacking and
modularity; those transitions should use generic security_*() hooks instead.
More broadly, carrying a self-contained 12-kind predicate engine and
in-kernel JSON-subset parser duplicates Landlock and existing LSM hooks whi=
le
expanding kernel attack surface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D1
