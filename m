Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744924;
	b=yw/zuzWHlrh7znqaVAZmulQgv3O/j9n8GNNfGBVtGWyyw2hwNEy6PuLdHC9nAGXjN5i8
	 LzUDJzcTWGgWdKsW/aLvJEDY1BuSHHJDC9M6tkx86Npm34GaNJv7jQI0fs/V5vaYGlhvT
	 cbj5woU1xNQNTtutolxKMAlToTWQO0zUcKBySlQ2hnNN6b/XAcqdp0Fq7NZy0QSNoDXLv
	 6ZwN7dB3w00AtE7Mu3lOLR01x3n8iLlAQ62kepsoYw8s7/zGuZbg+ci7zo9YLpy1chKQ/
	 Vm/UDGWjErda1E+jG4qiJPr9SU6iEMbgsUCqIW8c6KMw9kuruZZW2j8VxqcSwyuB4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744924;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=7at0hUDYI7LEipF2Tp4Rxuf5ei+izUEfm2Mk6SFgJBg=;
	b=L4Tk1TvOdf/4LAroj3RiNozoTgbYB0zyVJjzl6AufP2OcEUFqgfnBTE5tjFbVmLTodNp
	 7H9bDavcsPCMIZsEv7N9he42/5vY4jbRgTiG6jaopVX/yIDE+awzk5LSsmRFwu31gmvFJ
	 CzNtw0O5u8G7JVC25VBzFCP8LWjdooZZ0QBaadW1D01kSo+EHdyG8raV7cuImEvSlABn0
	 Je5hUKFfHmW0+ZOsdGpnWqiF8xeGONqhUExBkp8MJqS2yGXVfECuKVX9EYM2gHrr5XJN+
	 fCWzj0zIl/0vHXDqkUWBW1nsrufVT89F0QsR1E0CRYEtbK65+LuM3u3WkxLXqGeLKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aojit1MH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCB8606A31F;
	Thu, 31 Dec 2026 19:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aojit1MH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F57F1F000CA;
	Thu, 31 Dec 2026 19:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744924;
	bh=7at0hUDYI7LEipF2Tp4Rxuf5ei+izUEfm2Mk6SFgJBg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Aojit1MH5lwnrKesv6P8ITwfaQ2PXBzk6HDcjW6vc4ZQ2GEsng+wEcIHUHej3xQuI
	 O3AN2s/6F29uzWWUsKP0sgVQGTxZJsfZJ+r9qYxzgpFfAHSFrNbsthtjxkdKjZ1dcJ
	 Qscyg6K8+DrhU15YplX489fip5Lx6tzDNxLUiN4r8WQmirqcXadRZOZ15hQV960jvp
	 xFSrKUkqkPViQUJfD8/5asVHSXwslZ6/XwgKOhBTO6Lc/ce/vDALULjxsplBrhTOEG
	 MoSyoMGkc90i8btOpkKvtB4ALA0oxmGH2YbqIdhBZcLttQ69xzDJAkBpwiEYaC52pW
	 nAGSrqtEuFh1g==
Content-Type: multipart/mixed; boundary="===============0255305975248998243=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ba0a7e5b6c32cc92fc67b41b97010a917f05e8923c58d5bb168f8e56a6caedde@mail.kernel.org>
In-Reply-To: <20261231143605.2207987-2-sashal@kernel.org>
References: <20261231143605.2207987-2-sashal@kernel.org>
Subject: Re: [PATCH v2 2/2] kbuild: Relink modules when scripts/gen-btf.sh changes
From: bot+bpf-ci@kernel.org
To: sashal@kernel.org,nathan@kernel.org,nsc@kernel.org
Cc: andrii@kernel.org,ast@kernel.org,ihor.solodrai@linux.dev,petr.pavlu@suse.com,ljs@kernel.org,linux-kbuild@vger.kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,sashal@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 31 Dec 2026 19:22:02 +0000 (UTC)

--===============0255305975248998243==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> kbuild: Relink modules when scripts/gen-btf.sh changes

TL;DR: No functional bug found; v2 feedback seems unaddressed: the $(wildcard)
guard on gen-btf.sh may be unneeded, the commit message justification looks
inaccurate, and the patch may need splitting.

> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal

[ ... ]

> @@ -117,7 +117,7 @@ lineinfo_ldflags_last = $(filter --be8 --build-id --build-id=%,\
>  endif
>
>  # Re-generate module BTFs if either module's .ko or vmlinux changed
> -%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
> +%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(wildcard $(srctree)/scripts/gen-btf.sh)) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
>  	+$(call if_changed,ld_ko_o)

This isn't a bug, but some of the v2 review feedback does not appear to be
reflected here.

Is the $(wildcard $(srctree)/scripts/gen-btf.sh) guard needed?  It was
pointed out that install-extmod-build installs gen-btf.sh unconditionally,
so the wildcard could be dropped.

The commit message justifies the guard with "A tree for external modules
that has no vmlinux never runs it and may come without it."  Is that
accurate?  The vmlinux prerequisite is missing in that case as well, and no
example of an external module tree lacking the script was given.

Could this also be split so that the long prerequisite list first moves into
a variable in a preceding patch, with the gen-btf.sh addition on top of it?

The author agreed in the v2 thread to reword the changelog, drop the
wildcard and split the patch, but this commit still has all three as they
were.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/53022477066
--===============0255305975248998243==--
