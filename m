Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843633;
	b=1oLYF1QwmK2V5xs/olEkAJmX5PieYYX+5XmAD9XrK/2+Xf3yxifirMF3Zcbwfh4+Zn4b
	 JCw1oVI+g8v5hYh5gGJ/BuwaE75u69J5fgq5QiSWEdXJYaPrcnilyHE76bV7dRNRGlkmd
	 Qytw1pADqn8oKaECELHGJm34iPWCmOAU3PcaZ0AFH9rJO2IjH5vKIy/dFUrsQnZQanewm
	 wpyLmVNfg6rDJj3/UrzofYhKScY+AV8BAIWLhXILH1ObC3I9uvHXwFsA4nMJySDvu6wv8
	 4/FrLhYzLkvFK/+9QZ/irS5inlgtYcmz4vTbOYvUAU+YlDmEds5ZeijI107kUMbJxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qUvqVstLG1Oo6DDTnT4FhEoL421MLFLyDb9Z1z6ex60=;
	b=xem3yjVNKRelLf01c5ZAJSLLv2+ghgKJHiixuIm07vFB4KVWoV4u0BkbBn32gy6uc+ah
	 qHYhioz4TE9iQ4dP2O+K18VG2MZIZSF6ew0kS6E//gJ9p1t6aNxgRWNdKac7ywGSfzxod
	 kfWw7mWk8VoeeYiOQMA1bdGsvs5oxpbN8xIIg7LYPLCAt5JgvjwcY26HpRssqKg5Ye5Tk
	 jZfzERkjFWGrZ6O8nN7VvzUQUWLEehbQO3s7EZuauSdvh2u7BCXfC9h+ndoOujyoWac2q
	 5JqZaWQVnYcTYiIyDTNlUnXrwlQ6n1L7DJMuPokMwGoYZS5hoGjvfSVcUsjJpWnWL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NP/TwMkn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B536606A31F;
	Fri,  1 Jan 2027 22:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP/TwMkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B561F000C4;
	Fri,  1 Jan 2027 22:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843633;
	bh=qUvqVstLG1Oo6DDTnT4FhEoL421MLFLyDb9Z1z6ex60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NP/TwMknHoiyTlFambQzRIwrDOeoeN/3BYNPPWUxSymHpjzfmt7lJOP/5qs9VVN1z
	 BKj5twl5sWMls+MzFqm9dxgtwguibGIzvGOcGpMYlZ7Jl6b6HdKX/fe8Ls9/YZZYs1
	 C3RUE8tfmIR8qFa232RpnEQPLhSAOEBUXr/0Eo/uQT8vuHA1M2JWEnnYaM9pMhLC+p
	 AyuLxrESreqCj3U8BFgPtCnr+NqOiA/nz6eFdkQzOw2Ys2QPH/g67cO9HFSr9cLf5N
	 M4pg2eokSpw6hUiNXkRvy7DDoKG4ajqzY4d4q5HFqZVXKqQhb62f8crzaDrvil4DIG
	 CHbsaCal4O0/A==
Message-ID: <sashiko-outbox-295070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] kbuild: Relink modules when scripts/gen-btf.sh
 changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <linux@weissschuh.net>, "Petr Pavlu" <petr.pavlu@suse.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Alexei Starovoitov" <ast@kernel.org>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20270101224022.804008-3-sashal@kernel.org>
References: <20270101224022.804008-1-sashal@kernel.org>
 <20270101224022.804008-3-sashal@kernel.org>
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
Date: Fri, 01 Jan 2027 22:47:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: missing Fixes trailer for commit 522397d05e7d
--

commit 7dfc20e7799f30929bffcfa4fe74a62840ae1eb7
Author: Sasha Levin <sashal@kernel.org>

> kbuild: Relink modules when scripts/gen-btf.sh changes
>
> scripts/gen-btf.sh generates the BTF of a module, but it is not a
> prerequisite of the module. A full build does not show this: vmlinux
> depends on the script, and the modules depend on vmlinux. A module that
> is built as a single target keeps the BTF that an older version of the
> script generated:
>
>   $ touch scripts/gen-btf.sh
>   $ make V=3D2 lib/tests/lineinfo_kunit_test.ko
>
> The module is not linked again.
>
> Add the script to the prerequisites of a module if module BTF is enabled.
>
> Reported-by: Petr Pavlu <petr.pavlu@suse.com>
> Closes: https://lore.kernel.org/all/0eaf9ad0-4add-4bd5-a652-acc454029f6a@=
suse.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

[Severity: Low]
This fixes a missing build dependency introduced when cmd_btf_ko was
switched to scripts/gen-btf.sh.  Should this include:

  Fixes: 522397d05e7d ("resolve_btfids: Change in-place update with raw bin=
ary output")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101224022.8040=
08-1-sashal@kernel.org?part=3D3
