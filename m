Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728229;
	b=kStnhqKL/GDvj9Yn5sqLtC5qCYuqpaiQ2ViZotrcbGTGYlDq//YrmTLuYTkBbRlczbU6
	 nmoVihHVItzEtNG9rcsR4MgyIP704eooqxntKv4sS/A2Luxk3ALzEPCAwk2jdoqe/hcGX
	 JAzYRHaHfOL9ulzDZd90SBLpRTYP/u1JQOOFWClTz+d1K/xhP8QAFT2ntHkLW0Ej3z7EI
	 r6SZP60XvqVYcuQWzaCWFCLUp7PXNM1j9PGn6gtC2D9sPMAcJIKOA0nN82Ge4/abV/+Xa
	 u2ugEJuIDstLId4uHh8IPUhN6aowYWrUbXWTi4YmIabW4ue/UIa8LedjRGvKKh6zFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HJIeYLV1lHWS7XG2RKRDBLBNgFToay5HR8EBcUMg1Ls=;
	b=UOCIAPYhftTKhw8oBD9CRv5kd72XygCWNA/QUcHO+FskUvvCvHY+6skMF/NYGX16a9vR
	 TkEAX6ufrl5xEEJb1eYjz+UfEAAH43BpYeuV7vZitF4NmT1MsP15Eqzg8jzi//wdwovvp
	 rtU+7NYHYB7cy4sYeqS/cVBT0QB2v3ukuGGBtVX9PgC76musAAthtLQyf2vnPh9mq8Wv1
	 CR+rIXpb3do/Tr8lIfsht2G+9tUSPRvKYEiXKT8B2kSeopg8Epz4KX4qeH4aqxB7QSWoQ
	 tzWKvC9l/HZglPpWebSbVvYu0t0UOw3kcP+sbRr4RHsqnBCrIqRBTdUT7xFkFxk5mUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBHr4dIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF7B606A6A8;
	Thu, 31 Dec 2026 14:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBHr4dIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2C51F000DC;
	Thu, 31 Dec 2026 14:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728229;
	bh=HJIeYLV1lHWS7XG2RKRDBLBNgFToay5HR8EBcUMg1Ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eBHr4dIAtuEKslUJEtNKOoFN5v/PyTYZX9rTSRTE7XApLnR9DzMiAthmRC6zsmSqQ
	 OH9cGd7hn0aiqr+LGFlbmWonb+zC5XiZ4u3rIe4ddiuJOwc45qFqYN1ful1KcXucje
	 JnGo6bHckU4JDXPJozLt2qtt35xaZCwqI4LvnYULdrPHyT2hMCpO4SFE2eWtRLgOpc
	 Q1uJPeYJjClXBwnUxN0NPOi0sKiu5W8SFqeB1paJGZbqlVDuOAzAm5bKKzCkZB0eUD
	 tws3wnEQSV5qX2+4J81mrcfc1K8bDPor5YHInT4/PCLzPjMUw1iGY8JMLerwwhy3XX
	 YT7h/9uljco6A==
Message-ID: <sashiko-outbox-294012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] kbuild: Regenerate module BTF when the link
 command changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Alexei Starovoitov" <ast@kernel.org>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261231143605.2207987-1-sashal@kernel.org>
References: <20261231143605.2207987-1-sashal@kernel.org>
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
Date: Thu, 31 Dec 2026 14:43:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: %.ko recipe calls private if-changed-cond instead of
  if_changed_rule
--

commit 4eb77db074629258c8b6fb33fca3c6d2510f9b76
Author: Sasha Levin <sashal@kernel.org>

kbuild: Regenerate module BTF when the link command changes

This commit changes the %.ko recipe in scripts/Makefile.modfinal so module
BTF generation runs under if-changed-cond instead of newer-prereqs, ensuring
BTF is regenerated when a module is relinked due to a command-line change.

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

[Severity: Low]
Should this use Kbuild's public if_changed_rule macro instead of calling the
internal if-changed-cond helper directly?

In scripts/Kbuild.include, if-changed-cond is an internal helper for
if_changed, if_changed_dep, and if_changed_rule with no other callers, and =
it
relies on $(call ...) dynamically scoping $(1) into $(cmd-check).  Calling =
it
here also evaluates the change condition twice for every %.ko target.

Defining rule_ld_ko_o with $(call cmd_and_savecmd,ld_ko_o) followed by
$(call cmd,btf_ko) under CONFIG_DEBUG_INFO_BTF_MODULES, and invoking
+$(call if_changed_rule,ld_ko_o), matches rule_ld_vmlinux.o and
rule_ld_multi_m while checking the condition once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231143605.2207=
987-1-sashal@kernel.org?part=3D1
