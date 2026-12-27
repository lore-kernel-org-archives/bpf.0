Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334273;
	b=kOa/3UkCGdOlIOrA0p+rRCZHa7SaH5QhqOC4e7/lkk5O6n0s+f0CiLw2FmeUwXjDfYMT
	 WA/z63YgV3NTHLzqXCwZHDr87eHLrs3Li0vQdr8QOfz5QLI/MQ8RvkJjwmiaOEmZZcPin
	 /rsw/isJnaCk/eVazK5br1WUe6Gsbo18JP4Ljn7GaolwgGo6gwNCPI0brlXCppigGrSsr
	 pJKIRKUrpEujVE1XsjbP4N7z+OLPZeBvCJN8DAbohfMmBD97jPkqPopXtyHjyj7/bpMBh
	 Op3kHoR3arP5kylCJkic95IwbE5c2I8MGFDQgGuzbnK01+6VkvQDk8vIJVlCaWHDo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RYDkWRvgMF8AvB/m4kPMx0FAy1ibcY1o+mrgRCWwt8E=;
	b=ShgTr0o8vdxkc9/c6+W3Thke8RcflMMqDQ5UUP3jCflV3nd8Z4KKOWYjYTTtwPrdrawP
	 28EDhleDeoIQ+Wbl5fZoLxxPmrUr8/FJVahodLGkebqIQkf3kAU898FR0vwrP5OfG8B5H
	 Ry0AdZW0BnRp9z4sAQzYQqIr0H9DvESKQFMCbWMHL/x556cHlo9RJKVufb5GixBNJf6fI
	 9uimGPAXBgoeSOUJmw9tLZJMUdgm4cjW8WrzisNznfFlKPtx//wMmisdlSM3W4CxvTVen
	 wXqzRg4ziOhZWuZQRGhtdW8ZoIk8rHzme0Mu7PUVBhD6b0+32JuSvnM0oGBVyxP8jzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H18TOSkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA3E606A31A;
	Sun, 27 Dec 2026 01:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H18TOSkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EC41F000DA;
	Sun, 27 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798334273;
	bh=RYDkWRvgMF8AvB/m4kPMx0FAy1ibcY1o+mrgRCWwt8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H18TOSkMxYSDU+SWUpqV5aTdA3GystlOM920UsrUcCdHlud0DtENbnAv79glUvrRv
	 4Jz7gDvLXwMIxOvCLjBFSml7cVXKiqk3vr2AZbqkEXCrztGmgsjUleVUddl5xZjUTu
	 52UFP32nRx0XEqQ+fWaiDldlcM85u1q5Jq2Db7B3ECn11a/9V0Y3+aAM3jKFtInhD1
	 ryWf1FaKm8XxKgfGvNuTstOp85YzjXsQ/9X44096iZOoo8bI2boxicbXu83y1iHV+p
	 lkrazrqoF8X7iGoynehGDlETUmTJAUHUJ2MWBkAkwZXEMSzXBNcJBmgT3Ihc/i1Xkz
	 orv2Wu6CQHg5A==
Message-ID: <sashiko-outbox-289308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: Regenerate module BTF when the link command
 changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Alexei Starovoitov" <ast@kernel.org>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261227010906.3143020-1-sashal@kernel.org>
References: <20261227010906.3143020-1-sashal@kernel.org>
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
Date: Sun, 27 Dec 2026 01:17:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: %.ko recipe calls private if-changed-cond instead of
  if_changed_rule
--

commit 78e11e8e7a138e15322237c7cd924604aee2c39f
Author: Sasha Levin <sashal@kernel.org>

kbuild: Regenerate module BTF when the link command changes

This commit updates the %.ko recipe in scripts/Makefile.modfinal so that
module BTF generation runs whenever the link command changes, not only
when prerequisites are newer.

> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> index 458b56620ce70..e1692fe94c175 100644
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal
> @@ -120,7 +120,7 @@ endif
>  %.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $=
(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and=
 $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srct=
ree)/scripts/gen-mod-lineinfo.sh) FORCE
>  	+$(call if_changed,ld_ko_o)
>  ifdef CONFIG_DEBUG_INFO_BTF_MODULES
> -	+$(if $(newer-prereqs),$(call cmd,btf_ko))
> +	+$(if $(call if-changed-cond,ld_ko_o),$(call cmd,btf_ko))
>  endif

[Severity: Low]
Should this use if_changed_rule instead of calling if-changed-cond
directly?

if-changed-cond is an internal helper in scripts/Kbuild.include with no
other callers outside if_changed, if_changed_dep, and if_changed_rule,
and calling it here also re-evaluates newer-prereqs, cmd-check, and
check-FORCE a second time for every module.

Defining rule_ld_ko_o to run cmd_and_savecmd for ld_ko_o and
conditionally run cmd for btf_ko, then invoking
+$(call if_changed_rule,ld_ko_o) (as rule_ld_multi_m does in
scripts/Makefile.build), uses the public Kbuild API and evaluates the
condition once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227010906.3143=
020-1-sashal@kernel.org?part=3D1
