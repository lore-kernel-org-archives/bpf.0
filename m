Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743387;
	b=2gWZZgKhShNKvDOSPN3sesdU5lXwAv9Up9JBBD01/jc4aS7MVsJNFEXz7EnBtBOawSGY
	 abHomJDlFAM1bAImlrLNOnsbKtEVGwnnSaTrGvM2qzUigDeZHDyNbhwALrnrFjPyNaGGq
	 4rGde5vgEQBVVm0hfTRHvSuaX1mkyb8HJ7JZrzQcQ3DchsDIy8pyzYcMHa1MO5PpkJhhL
	 zBWqxsC+vzketSPEKOVvVZ4K2/U2tpf0nGqwmWnBPDYMtMD6+7geRpnrzwr98BIwsfLI2
	 3oTbAWptPmVK9/agvxqvBCCD8cyGmj6aAFRA069tudnZ5IJ4apcHlz+7ESj9wYQnYlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dc+sBLsXhAYcK+FdPcKGcOp2W7Tk4U1K3VF4wMAO720=;
	b=egfjx+QCZo8+ND3KosCFtFsS5dmI5GzsaL3w0mOCYLjl3wTkDsTHHqoVN1l6vbnS2DVd
	 8dgADdKtDebYcnWnL02gX/LZzKdg0Wca2ZaNKY340iWh+EMJP5kNm0YYvkrmjuUUbhIkt
	 bkfuRDS9WxX2ON66Rb/X0NDXON6fN4LSzhp/GXLiofBvYudwhAc9RB74hxLDPqNTSGEk3
	 o8cPxA1yIPEt08UZ6ryVeHu7/X8CX6AAjRd0ajhU6wI4J3MhKzEn3Ciomph1jUFqOUSIU
	 FToK6Mxn4XQqcvpZqqJa5W7IAB98mAdQ5OR7P8skHa6DOWqLrek1Uvj1otF7olMSTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CB4HjuFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E142560A3824;
	Tue,  8 Dec 2026 15:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CB4HjuFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8760A1F00A1B;
	Tue,  8 Dec 2026 15:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743386;
	bh=dc+sBLsXhAYcK+FdPcKGcOp2W7Tk4U1K3VF4wMAO720=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CB4HjuFBYkMQGicshMtLD6I+VA0jwtDPcS/nos2w4/Ph3DdjGcgwPBb7LpynflHtA
	 GU6j7UPt3x4b43dqS8FxUfxT8/wfYCVLJRyJSpXI1Ky+qdn0ujbQqtb6orB1uslMIO
	 CHJiEP1F620+ASTLGlRg9qY8SRrvwjlcxzP8QWsdMJq0xn8PF+6s+OclSh2Uu+3zPL
	 N1XuAaB1X7zF+kezPLAZRVsZqliMF+lLlf14cUDOPQg1ye5gKNgiDhsA630qvm93u7
	 VuQNeg4EuYOJu3hfisrPrivg9RSfOt1u6zaM2PddxAJTwht3zUHxteCKpaBLvPOMvi
	 FszlL889DmCZg==
Message-ID: <sashiko-outbox-256882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 25/30] security: Mediate run creation and entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261208144501.1176622-26-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-26-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:23:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] security: security_runfd_alloc() delegates failure rollback to
  caller
--

commit 15bc0b2464e99691344cb07a0ef59134ac63a84f
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Mediate run creation and entry

This commit adds the runfd_alloc, runfd_free, and runfd_clone LSM hooks,
wires them into run creation, teardown, and clone3() entry, registers
the hooks for BPF LSM, and exposes read-only accessors for a run's
namespaces and creation flags.

> diff --git a/security/security.c b/security/security.c
> index b7d57ca7197e3..a9be3bc01f7de 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -5820,3 +5820,46 @@ void security_initramfs_populated(void)
>  {
>  	call_void_hook(initramfs_populated);
>  }
> +
> +#ifdef CONFIG_RUNFD
> +/**
> + * security_runfd_alloc() - Check permission to create a run
> + * @run: the new run
> + * @flags: creation flags passed to runfd()
> + *
> + * Check permission before a new run is created via runfd(2).
> + *
> + * Return: Returns 0 if permission is granted, otherwise < 0 error code.
> + */
> +int security_runfd_alloc(struct run *run, unsigned int flags)
> +{
> +	return call_int_hook(runfd_alloc, run, flags);
> +}

[Severity: Low]
Should security_runfd_alloc() call security_runfd_free(run) internally
when call_int_hook() returns non-zero?

Other paired object-lifecycle wrappers in security/security.c (such as
security_namespace_init(), security_file_alloc(), and
security_task_alloc()) roll back earlier stacked LSMs inside the alloc
wrapper on failure.

Delegating rollback to the caller forces runfd_create() to keep a
separate err_security unwind label, and security_runfd_alloc()'s
kernel-doc does not state that callers must call security_runfd_free()
on error, creating a leak hazard for future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D25
