Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727769;
	b=X5uAiQj5HLyPp572PBtLGi0CzFkRgkrl+9C3ZU23y42Scico4oA0MIxCMV4FT/3L5YRR
	 bO5ISVzmz7sDUb84J9dayvafxrgFYrOe6/UbpFSChIzVYOE3fr62pUlG2ZCQIicfOsqSw
	 oaUy6H4V7jKE2bz6uhN1p/2qsXZidcsFtfCfW5aMarudD8GPh4ZlYjx3gdDjlA8UVJFWn
	 fRP1Lrmp1Vl1PBIZK9aSupbvJCLKBG3NXbwBUOzejhw4ouIgRpC1SPOwgYQvooHbCV2cm
	 P4Ar+6+qZX+D0qEmYOygOu9Hliiok4tJzWjzXa1iXIOeFz7J81DeyqvVi4jGDwgmPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CSblQ180wkuhctr0HdgxCyuXDWy+V8AvDuSURjrWwrA=;
	b=qQPu1GyT1mkgUwEPFkqdr7wNN9Nfzkm58pFPguOCicI/9LnaVxuwta1lnqtgBNmnByH6
	 R8nluJ4Y2Pi3Hbfg+miBoUYTpy0i7+SYm+rX6xPOj16TCb4V0GpmmlAMKdBdMAWWs31DS
	 pZPbwvBb2+esbwSVoO1vVN0q4N6Pa6AuLKm7RsQc7HLe8MNC74wSbpqmJ/MaU9VN9+Eul
	 +fJI1I14sYyxZZRK9v4I+jaZWevnDNpi5o6YMQ4fYTaATVz+Cmybf2iCIQRNkVZtKNx4D
	 qXEHCpA4EqTc6gWJhvpFAGxyiX3QFqmn4fjfky8fYMsbbwqrWcHKClnarktSeGDPiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdwCNLOA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAA7606A691;
	Thu, 31 Dec 2026 14:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdwCNLOA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517101F000DB;
	Thu, 31 Dec 2026 14:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727769;
	bh=CSblQ180wkuhctr0HdgxCyuXDWy+V8AvDuSURjrWwrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PdwCNLOA+Grpz3inR38EyBhEsJRbPargjqYolGDOaslaWJvU7hAjc1zs8Angj75+k
	 6cQBawQN89RQYMMZg9tW3kFMxtjiRJHt/l7Cg9Yc7p8n2buu4zvoZo+HlvjAUnWbLI
	 y0wGs4GPv6Z0tAVlH0A8lqztjREAWtXjvP3pxzZuEYUkDCdTGoL6tYD6mPHaYtLWvN
	 SVbFcFgqaYaAh7jd/Dbx8hkjqhD+K6IXRRM1m/gTVplEsYQGrL0InYKukCBOmF6hr0
	 QXEHpVehv7GxGdOz9vmyT1On/ZiTWj6Nl18fKBAGz7YvlyEHN6cbb3AzHJ34MH/6AV
	 PvQZd0b0ee45A==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kbuild@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH v2 2/2] kbuild: Relink modules when scripts/gen-btf.sh changes
Date: Thu, 31 Dec 2026 09:36:05 -0500
Message-ID: <20261231143605.2207987-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231143605.2207987-1-sashal@kernel.org>
References: <20261231143605.2207987-1-sashal@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

scripts/gen-btf.sh generates the BTF of a module, but it is not a
prerequisite of the module. A full build does not show this: vmlinux
depends on the script, and the modules depend on vmlinux. An external
module, or a module that is built as a single target, keeps the BTF that
an older version of the script generated:

  $ touch scripts/gen-btf.sh
  $ make V=2 M=<dir>
  $ make V=2 lib/tests/lineinfo_kunit_test.ko

Neither command links the module again.

Add the script to the prerequisites of a module if module BTF is enabled,
and only if the script is there. A tree for external modules that has no
vmlinux never runs it and may come without it. With a prerequisite that
does not exist, make fails to link a new module there, and leaves an
existing one as it is without an error.

Reported-by: Petr Pavlu <petr.pavlu@suse.com>
Closes: https://lore.kernel.org/all/0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

 scripts/Makefile.modfinal | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index e1692fe94c175..28aaee54b2bf4 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -117,7 +117,7 @@ lineinfo_ldflags_last = $(filter --be8 --build-id --build-id=%,		\
 endif
 
 # Re-generate module BTFs if either module's .ko or vmlinux changed
-%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
+%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(wildcard $(srctree)/scripts/gen-btf.sh)) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
 	+$(call if_changed,ld_ko_o)
 ifdef CONFIG_DEBUG_INFO_BTF_MODULES
 	+$(if $(call if-changed-cond,ld_ko_o),$(call cmd,btf_ko))
-- 
2.53.0

