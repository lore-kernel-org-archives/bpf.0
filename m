Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743767;
	b=cCq+MGtpvKnMw+YqV3DhKCvC+RtQ++3XifMwhxQZWFqedhPL+wQdyBYS+HPTgcsHXDgy
	 Ce85k3mSjijTeE6sn/qAa1og6Sl8wJOG56kmy3Wa+DtlDLOfe3tT61Tm0BoRHMEywurlO
	 I9j9HGMC+3b7SWTs+zuhAZRXmO5k1ALrEEuYaZ8dyvK9r+OvePBZZrIhlALhYwmpXwFvL
	 gKpk/gZIpL98/JX9BmesyaY6z91oBXc1uq4Ocd7vlN+Ub5XQ29y062TJufYIXpgZ6e1D2
	 xV5HpBdd1yYlPVX59q9RK43pnEOef+OZqI7nKzlHXFv5q3jtBj7x0Rjhp2c7dGJUafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bdbRDNJRnoEHB/zSbSjRTIWWMt9zbg9kPr6NLcLfs/w=;
	b=IMcUWieBxYJz3/HOGVDArCOcn+eVgC+ZGCNC2IAhtVQxgG/m1uAxIuua+RtcEjZ4T8ga
	 P8FCTRhTSqVOh+MCONTZExA//EjGuj33oOx5b2s7UPlpCODLm9EWj3MSUHuz2ez0VkzKA
	 VzEydELR9vh1HNZAfbzAcJyiFnOrKifdp4lkeGFlQu9HS90FuO6xAh8FGjrdlR79qqIPE
	 QIrwuj07wDHT5u5EwYn6AfmT8vaCd4EXO18x7t7a8Kqi56xw0TPFXEgb7UJ2JqIfXBV0p
	 nLCKEqT207P9qj18k18GWL4pKpy/cI2sgEy/7mf0y7QQyxXDFvL1rlyqQnRqd156/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEvNe810;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35722606A31D;
	Tue,  8 Dec 2026 15:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEvNe810
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35951F0092B;
	Tue,  8 Dec 2026 15:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743767;
	bh=bdbRDNJRnoEHB/zSbSjRTIWWMt9zbg9kPr6NLcLfs/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEvNe810YvB9sgX4yiaXWXfeG1yK330dVJdNGFIJYNyvyLIBbWxLqZnRZJJYesBtF
	 xEAisWYBH8p5EmjuwzAJOO5TUvbOwm4Dv7QgNIHkfjLKjXnL6DOl6HD45+xSjo0p2O
	 hxE8MxXS0NU94K9TOTqtPnB0ej9kK7xFmHjktvs7MW8d6rm4OE0q1RG9OkggsR31/K
	 rWEsAmcrDBHoY9GgmxW6Jncvd2XZ0UEz3/8qsWWe9VKIjPk18HpgS28/fMszcb7ldT
	 jE6Wf048S3bt0lKyFsnCVUoK4FnI+T1tIZq6o/LTuHchHN2Zpndc+9V2SGBhu4foo6
	 NqlBY+pOcQmaQ==
Message-ID: <sashiko-outbox-256901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 22/30] fs: Support FSCONFIG_SET_RUNFD in
 fsconfig()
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
In-Reply-To: <20261208144501.1176622-23-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-23-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:29:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fs: mix of __free(put_nsproxy) and goto error handling in
  fsconfig_set_run()
--

commit 9508e3b8a0e139bfd9cfa0e51d51d66c1d833d9f
Author: Jarkko Sakkinen <jarkko@kernel.org>

fs: Support FSCONFIG_SET_RUNFD in fsconfig()

This commit adds FSCONFIG_SET_RUNFD and the ->set_ns() fs_context
operation so a caller with CAP_SYS_ADMIN in a target run's user
namespace can bind a new fs_context to that run, and opts tmpfs, ramfs,
and devpts in via FS_RUNFD_MOUNT.

> diff --git a/fs/fsopen.c b/fs/fsopen.c
> index 70024870fefa2..f1ebad747ad92 100644
> --- a/fs/fsopen.c
> +++ b/fs/fsopen.c

[ ... ]

> @@ -41,6 +46,91 @@ static inline const char *fetch_message_locked(struct =
fc_log *log, size_t len,
>  	return p;
>  }
> =20
> +static int fsconfig_set_run(struct fs_context *fc, struct fs_parameter *=
param)
> +{
> +	struct nsproxy *ns __free(put_nsproxy) =3D
> +		runfd_get_nsproxy(param->file);

[ ... ]

> +	ret =3D fc->fs_type->init_fs_context(fc);
> +	if (ret < 0)
> +		goto err;

[ ... ]

> +err:
> +	fc->run_bound =3D false;
> +	fc->phase =3D FS_CONTEXT_FAILED;
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but fsconfig_set_run() mixes __free(put_nsproxy) with
goto-based error handling.  Cleanup API conventions advise against
mixing scope-based cleanup helpers and goto unwinding in the same
function, for example by factoring out the post-reset setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D22
