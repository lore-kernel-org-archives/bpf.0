Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433897;
	b=ff2faQzkbzdoTk8jZVSWe5N4lAsmxzpNGeWxKaLSEm5KmAEei/A+o71+ECL4eCLT67GT
	 SbaQnZBMSODc4x/24DiPbZnUbKlD8YzKuyynDUvbfPR6PrjZPqkf4OB5YIHrrc1PjCZ15
	 ko7NLt+XOh1tRqj5hGXyeMllP3ao2tshKyefR5OFn6XnklR2hjIsYM/qgVRccdC1eHuGf
	 QBl/7Lt7GvxdLAZcSQz2vbCvrQCI102qrYNCqdPq1gEtQ8EutIHj9t1wqwXNUNSWKpsC5
	 jk4RfCzBJdjyZlC1/LNyGdy+lH3YdbZ8LZCIc5tIVAdT8R2yo+N58sS28c261CjcuOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433897;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=OA6ACVkbT8sU9yYLHRj/Nf/0VN+eJzcLFBurdyim9gk=;
	b=wgRwB1K0u0rDXB67nI6wey/9BNjbUzkOm+vaVwM6j0nxE63A3riHx5/ErWhEcdNSmaaX
	 lm3SWr++qAdyuKTM4dyz9h88xZl6D4GsSeom2S4We0vKKroQnFUTt23kLVVVUTBGAzo4s
	 Ad2j8r32aQh0UvR2dCAcJqBDaqtcR81TB7Ps6gmqf0P00n7krU4SQZwwHPX6sLMeu0LJL
	 hQcvQKmVlfB9qC/o/Yi6oFVAlwCjENi4Mx2WN19DW3i09VjBhJqL/Lpt0YqrUS939IC5W
	 +konTtOTLTP+PHoYH5g3T2odE40BZISvWks6eVjSdnwvK1TJidOLb2wJckgq6oH78qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bmjwt+Ht;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1E5606A31D;
	Wed, 16 Dec 2026 15:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bmjwt+Ht
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B45904E419E4;
	Wed, 16 Dec 2026 15:11:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 674BD60887;
	Wed, 16 Dec 2026 15:11:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E42C103C1EFA;
	Wed, 16 Dec 2026 16:11:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433890; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=OA6ACVkbT8sU9yYLHRj/Nf/0VN+eJzcLFBurdyim9gk=;
	b=Bmjwt+Ht8cO7F8IZSJ0J8zR19CmPqKgtcdNQ4AjZHp2gFNlPcZ9rxmIsTOxhqKY2b6+V9Z
	zlVg9pzB+OhE3aiNfih8htf77HSPMFiYJQmFdfvglu4XjB0Ssy7oAPPE+wiy5j6RMcOFMZ
	xD75iQqF2BiLkoWdvtfxV+582ULO1IyOO3oisHf5txsCxJZVsR0U+8s+0puKQEf0zcSGuO
	qUu5Bj8ossdyWnS2bKzb/OQbD316IA0zoPqChb3pvlAPNBJWZ/RhBROwE56bU2CEhjHHiA
	7uUy4/smlgFjz6WC7AFFOuKa1yB7r63H4AbRnUVnqkhVGw36cAVTcBcI3RKlEQ==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tony Ambardar <tony.ambardar@gmail.com>,
	bjorn@kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	matttbe@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	paul@crapouillou.net,
	thomas.petazzoni@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next] selftests: net: Add missing system defines for mips to bpf.mk
Date: Wed, 16 Dec 2026 16:11:01 +0100
Message-ID: <20261216151102.623525-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

Trying to compile programs such as nk_forward.bpf.c for a MIPS platform
fails, as get_sys_includes is missing some MIPS definitions and fails
with:

 In file included from nk_forward.bpf.c:5:
 In file included from usr/include/linux/ipv6.h:9:
 usr/include/asm/byteorder.h:17:3: error: "MIPS, but neither __MIPSEB__, nor __MIPSEL__???"
    17 | # error "MIPS, but neither __MIPSEB__, nor __MIPSEL__???"
       |   ^
 In file included from nk_forward.bpf.c:5:
 usr/include/linux/ipv6.h:126:2: error:  "Please fix <asm/byteorder.h>"
   126 | #error  "Please fix <asm/byteorder.h>"
       |  ^
 2 errors generated.

This is the same issue that's been addressed for the bpf selftests in
commit c7ad90736763 ("selftests/bpf: Add missing system defines for mips")

Re-use the exact same logic as in the above commit.

This was found when trying to get the net kselftests running on an
Ingenic X1000 platform for the stmmac runner of the Netdev CI.

The bpf-related network kselftest never built properly for MIPS before,
at least the ones that require the IP headers, so this patch doesn't carry
a fixes tag.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 tools/testing/selftests/net/bpf.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/bpf.mk b/tools/testing/selftests/net/bpf.mk
index e0e10cf44af3..1f0248e2812d 100644
--- a/tools/testing/selftests/net/bpf.mk
+++ b/tools/testing/selftests/net/bpf.mk
@@ -27,7 +27,8 @@ $(MAKE_DIRS):
 define get_sys_includes
 $(shell $(1) $(2) -v -E - </dev/null 2>&1 \
 	| sed -n '/<...> search starts here:/,/End of search list./{ s| \(/.*\)|-idirafter \1|p }') \
-$(shell $(1) $(2) -dM -E - </dev/null | grep '__riscv_xlen ' | awk '{printf("-D__riscv_xlen=%d -D__BITS_PER_LONG=%d", $$3, $$3)}')
+$(shell $(1) $(2) -dM -E - </dev/null | grep '__riscv_xlen ' | awk '{printf("-D__riscv_xlen=%d -D__BITS_PER_LONG=%d", $$3, $$3)}') \
+$(shell $(1) $(2) -dM -E - </dev/null | grep -E 'MIPS(EL|EB)|_MIPS_SZ(PTR|LONG) |_MIPS_SIM |_ABI(O32|N32|64) ' | awk '{printf("-D%s=%s ", $$2, $$3)}')
 endef
 
 ifneq ($(CROSS_COMPILE),)
-- 
2.56.1

