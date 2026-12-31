Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728229;
	b=2+0n2abp2YCbBWMcfgYvZx2n71WBExhIZWxTD5h01Q27umM9Eroj+KMjPnG7dhlbDcqV
	 pYw6oRkWl7V7jIXW67WCc6bj22jg5nzMKuDWx6q7WuSmGWDGBuNGxxTHT9/BWuPrhm7lW
	 qi+9m4mMplBhSnzeucor7BAOpnOcwO9/eQ3dNYxuDJEPQ+oSCI7ort5BgKoPsTvUI2sVC
	 y4JT9DP5eqYhRl+icb6XM30/45al13nwkXPDMthD6K9l24VoIhMIkcTVPGXgwAHWMGvaN
	 13H+BrC/kyVv+RRoqyJa5dq6ljPnSdW7AicKRCMReQRRJXjCZy18K2SSRl+cc/sP1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uHkDf6y/c/1Sg1aUglvfMwyvY+bu6xnYKfY14/dLxg0=;
	b=dUHeyVCcee4Y+MhVUSERyrQ55ZrF6WUOV/6nIo3VSHm/NSXLwAFOXIVyPd8Kc1sVXzQS
	 XdRzWSJZ1v/SDEeMHfwjWJ+0sgiwRgsFJG/BZ/TZHVfPrKibIp0PCY9vrnjyTy5CUqttC
	 YLH6tdMIqX5zU14pS6rsHi19dfPBXWMV0NKSjWZB3EWZDcb3l8S9oo8DUc8xFo4G/lvnH
	 HgoFIBpWBN2XvEkGMDdR/d69QBnJcdLqp6sr6FOdyULKP8n1ivofC7xAiiB+dIlgEMnQL
	 JaImzUfBpD3JGvLMkrgawsdKF3xasmeNQbOcMvTCK23EnPohddiOEt5ONWiuQOyeXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU0+CNZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F298606A69D;
	Thu, 31 Dec 2026 14:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU0+CNZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529F31F000DB;
	Thu, 31 Dec 2026 14:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728228;
	bh=uHkDf6y/c/1Sg1aUglvfMwyvY+bu6xnYKfY14/dLxg0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HU0+CNZNkKlmcxFHb1uvZDZpfzpgGjpwvMLFiuFkwE5HPql0hXZ4S/RlH8Vquk9wd
	 iuRuWR9WAU0Emz+7g5Y4CoTJrx+M0/HsEbfz+2So7r9GZan4lKc5DTLxTA8ZWb+/Ni
	 VKVJ0ei9wGoi/+kDCwqnx4bjwFILIACEPMm86/QEsstjVQanRgRX9jf9JX7z78kWLq
	 KR/t6WT71pFq/9+Bwh9zbpKKIV+7B5uM2/HKeMdGMDdLvE4KugvOknMibu/BJSlgd9
	 X8RN66GACuYdCU+ehKznfEwaMRh4tTUl9MI9lUc0LKQ+tA3E2wGNehBeIUNb3U8Pyk
	 z6n+yj8ZX83oQ==
Message-ID: <sashiko-outbox-294011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] kbuild: Relink modules when scripts/gen-btf.sh
 changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Alexei Starovoitov" <ast@kernel.org>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261231143605.2207987-2-sashal@kernel.org>
References: <20261231143605.2207987-1-sashal@kernel.org>
 <20261231143605.2207987-2-sashal@kernel.org>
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
Date: Thu, 31 Dec 2026 14:43:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: missing Fixes trailer for commit 522397d05e7d
--

commit ab389c326d467c389948db8e163ad7d939ff4566
Author: Sasha Levin <sashal@kernel.org>

> kbuild: Relink modules when scripts/gen-btf.sh changes
>
> scripts/gen-btf.sh generates the BTF of a module, but it is not a
> prerequisite of the module. A full build does not show this: vmlinux
> depends on the script, and the modules depend on vmlinux. An external
> module, or a module that is built as a single target, keeps the BTF that
> an older version of the script generated:
>
>   $ touch scripts/gen-btf.sh
>   $ make V=3D2 M=3D<dir>
>   $ make V=3D2 lib/tests/lineinfo_kunit_test.ko
>
> Neither command links the module again.
>
> Add the script to the prerequisites of a module if module BTF is enabled,
> and only if the script is there. A tree for external modules that has no
> vmlinux never runs it and may come without it. With a prerequisite that
> does not exist, make fails to link a new module there, and leaves an
> existing one as it is without an error.
>
> Reported-by: Petr Pavlu <petr.pavlu@suse.com>
> Closes: https://lore.kernel.org/all/0eaf9ad0-4add-4bd5-a652-acc454029f6a@=
suse.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

[Severity: Low]
This fixes a missing scripts/gen-btf.sh prerequisite on module targets
introduced when cmd_btf_ko was switched to invoke that script.  Should
this include:

  Fixes: 522397d05e7d ("resolve_btfids: Change in-place update with raw bin=
ary output")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231143605.2207=
987-1-sashal@kernel.org?part=3D2
