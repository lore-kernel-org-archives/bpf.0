Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631364;
	b=gra91IdGpC0AvEZupDmbeVxRm5vweowhzUv/5Xh9nJ2zM0WmhE/6xPnuHjLFZPEK6k9Q
	 7znAui90hp/0cegU4MgJww7kLpg6yendXVdb6k8bPfTpuAOOxkmZ0G+Yp63Td6cXgEUk8
	 FbmwmhPJs6YOi4nA3aboapeTmNamsmPna18N79itZZPXDkdapb70B8QxQjudssaAoqKSV
	 DIF3GS+EkOVbesGVCUAeTjSbnmzBGCQqEHit00SEon9GPezx807HEpVZjnTwxTUhgaGlO
	 K//rOAvphOnOWZ3YfehE6j1Ggu8gzZBbzY/TUkzDhpbV/qPQa3LZCUZscmelaD52iZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=//8ujychcRutlWh8P5WZrXCX+TPPSVsDNpEqIq+/y7M=;
	b=JDLfyK1mWXDIdFF6FdhNZTCAox2A2MVEbWDj8XNsxM0nZ58BKvicHa+Uo5tauNW2zeNO
	 HHWJpovaib5F5yreII6SXCC5rMgxWZzqfsbfip+i5CKeHga1YgO2ha7dz9pxHhXn/r1tH
	 3pGi3iBCd0I6wKE7AN8AhiF/juW/wNUdNyNStgJH30H+nklObhmyG+dMagcCcz9Hyhk50
	 SbehRZ10DI+uJsZ8UnhA0/stMV8W+KwQ42vGp56iX/3nSV521WGM8bj65fqxdtq0lVM48
	 Ia+WPnQPGvPZSOMdRQfkBqH4xFvBdA4dXS6A4Vw9bTa9mN4hsHN6hKc4Ti6HKDhUQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK7w5bfw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88C8606A31D;
	Mon,  7 Dec 2026 08:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK7w5bfw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0634D1F00A10;
	Mon,  7 Dec 2026 08:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631364;
	bh=//8ujychcRutlWh8P5WZrXCX+TPPSVsDNpEqIq+/y7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OK7w5bfwGavAdQuaxp8Lf6keXjvLFb0WM7NxMqjnnI3roff10gJ1Uh+ihTWXtXChb
	 paf8Rna6FmAfzlDQdDQMZVtjE6qAqArtUS4jvD2W+qIzsFKOOEqTrN9Z61ezZfgG7G
	 sJAvrvbp83UfQkD/0F0eVu7KbgzNU5IZ6rXlLSexFEgOwSjvd/wINprY9Vjyh1GJzr
	 /AcohI1Ja6t3+yljKS0cX9rFh0JsEsRH5qj3fdmUpG2ej2tMYRvWj093i+e7v9ZwRm
	 NbxCGuf095G5QWuZXgglDow8Mkucf1QZ5999Q3ytJ0b5CNrg4TAZqyAej3CEbwr+SK
	 SpbjrPb/cafcg==
Message-ID: <sashiko-outbox-253549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 13/29] security: Call namespace_free hook
 without a security blob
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
In-Reply-To: <20261207044042.3902629-14-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-14-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:16:01 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] security: missing Fixes trailer for security_namespace_free()
  bug fix
--

commit 29a640f2f7e717768d2abec3ea701f8d70dc9c25
Author: Jarkko Sakkinen <jarkko@kernel.org>

> security: Call namespace_free hook without a security blob
>
> security_namespace_free() returns early when ns->ns_security is NULL,
> skipping the namespace_free hook whenever no LSM allocates a namespace
> blob. Policies that keep namespace state outside the blob, such as BPF
> LSM programs using maps, are then not told when a namespace goes away.
>
> Call the hook unconditionally. kfree() already accepts NULL.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
This fixes the early return in security_namespace_free() introduced when
namespace LSM hooks were added.  Should this include:

  Fixes: f675d2e95569 ("lsm: add LSM blob and hooks for namespaces")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D13
