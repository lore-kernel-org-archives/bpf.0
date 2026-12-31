Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727768;
	b=0YEjRR8m7SBMGFNeNYhd8IM5NdFh9rZ4cyPxY9IG9baJPe/pkSIaetINgW3fPdT/j07v
	 elWvH5A6yCxT2Z/WENijwqt01Adslf4OV0Ez9uTrbZZe+J7B8Kkmjff3htht7//EP8RPd
	 Dg2UmsqOAuB8fkwVUN6lcB85GuAYDtr65pPsf3Cm6P6meg73NVCiuXkxQoiuwn/L5NPB+
	 nIxpUI4eQ81NP0KlRQDm3dCzhkMC9rJ7SEms0251kBGNqHWt1mTcXKLfGi55wbxqVVG6K
	 r+X8IKfh2kC5n02qyHxJjXNS7QgD5s6ekf8Mqj4fnWKwnw+pWEcZJCVMSDBbZq0ijGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D3pPjyAdJn/OYgl84wjS/eyuXRGXaSJOwGBP576ufFU=;
	b=eOmB4E72wP9PDobHJf+fsBhVWrALUsz9mc2+3LmBLSzDhalH052VROoeE9wuwb5Xgadt
	 trdeoJjkMBIRTtruP8Ka1LlnklqhSxAF/4We+mzeDbTOKOxKUra6QWvP+uXzeOz9wreTA
	 G9+nGMFjuIiU6o4Ithv+HGkzRjn6ZxYu9AQjdgKfu7rVDiSzz2jdo+K6uLWn1SZdfCwoM
	 ht5DbsFN9okkMF7nuqaDzzQe254327QhYuVBte3H5HF3sh/jSKzW+Ga9/B2L4ZSOjXlCi
	 m5zH3TlAD+Z4WtYvmQHdyjPhvxM2TBfouwQRvsY8Cvjbd2ihOStI+8mJNVErl+fe7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HajN634K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D90606A31F;
	Thu, 31 Dec 2026 14:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HajN634K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26431F000DA;
	Thu, 31 Dec 2026 14:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727768;
	bh=D3pPjyAdJn/OYgl84wjS/eyuXRGXaSJOwGBP576ufFU=;
	h=From:To:Cc:Subject:Date;
	b=HajN634K8Z3ekF/CO8B5+iquc6fF2vEyUxb4UrbSS9eA/qO2AA8M9FyKYZf5dGrnG
	 O1osAkebG3maR6aVEfnUcKVIUDhWnzspHKQ7E6mCQ1KYM69HKNjr4idz06HXLP3BrX
	 c0omq7iV2fau/twGFMxu4eJBA3XhrH46DLkti8PTDdsHh9x9A7+L7GhbXUxpFHxAYT
	 9XxlNiW6JZ24/t5WTRlhugN7SZsEg5jpL9lFngfS2E7UA5t/HomYwPVBcrM8dDWPa+
	 tVyZFUQ2vkDpveEV4J6zZA9wv8utz9ck/hXQVx9Ull63iZphj6Zc537J4tJ/i01NtF
	 jf+8kPY3ASrCg==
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
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] kbuild: Regenerate module BTF when the link command changes
Date: Thu, 31 Dec 2026 09:36:04 -0500
Message-ID: <20261231143605.2207987-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

A module is relinked when one of its prerequisites is newer or when the
link command has changed. BTF generation follows the link, but it only
looks for newer prerequisites. A relink that happens just because the
command changed leaves the module without its .BTF section:

  $ make V=2 modules
  $ make V=2 modules LDFLAGS_MODULE=--no-warn-rwx-segments
    LD [M]  lib/tests/lineinfo_kunit_test.ko - due to command line change

An external module loses .BTF and .BTF.base in the same way, also when
a configuration option changes nothing but the link command. The build
does not report this, and the module then loads without its BTF.

Use the condition of if_changed for the BTF step as well. An unchanged
rebuild still runs neither step, and a newer vmlinux still regenerates
the BTF of in-tree modules.

Fixes: 5f9ae91f7c0d ("kbuild: Build kernel module BTFs if BTF is enabled and pahole supports it")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: no change. Patch 2 is new.
v1: https://lore.kernel.org/all/20261227010906.3143020-1-sashal@kernel.org/

 scripts/Makefile.modfinal | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index 458b56620ce70..e1692fe94c175 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -120,7 +120,7 @@ endif
 %.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
 	+$(call if_changed,ld_ko_o)
 ifdef CONFIG_DEBUG_INFO_BTF_MODULES
-	+$(if $(newer-prereqs),$(call cmd,btf_ko))
+	+$(if $(call if-changed-cond,ld_ko_o),$(call cmd,btf_ko))
 endif
 	+$(call cmd,check_tracepoint)
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

