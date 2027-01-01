Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843228;
	b=EYZM6HvXaeklDVfJTepTWXTvl1yRcHLn3hL4e78tu6jFbqx63id0aVrKnw6ZRRKGe/VM
	 iQdIsxHu2rPBATO+pXPBvJuDGOwNhDutzsERiKuJsOQIDKxKg1H+0ISFRkfHfOJTzJEa9
	 lT+vQiHLuQN4DsthoExvpUoIdj5QBHZLWB/XaaBMecDiBPWzXuNYJjbCgx0FmG6GaD2nm
	 7YILgvQTHH4XNw+Meq0V7ft+7VcFzNrqDGyz5AdY5D3OEn8J74aptBh5WF7ioAjpNm/TY
	 YfkVlAdi7P750jr6MVv8tUW0ip28MAtVMjJbxBi9/8/AvmeZ94YDTgJHrXJg3sGoIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8hr099Z5CrwLZFv0XKwPHD2VMqmEQ2ezS4RZYBtlkA=;
	b=m06wk/WMRZ54j8XHhxNfIo71UPPwAB/iTruXw0sQKFdjiC0GXUuOmpsBEVJGaEUkZGhL
	 8jjLZzvlfHTA+/j8xXDb0VC6u9saMQ/iYePGp6dmHy8DcmB4XacsCToc64oSx5530jg6m
	 +MnRPAR5KXF63q2om6F2lyTqvI2cOLwbO7lAxWUVo0ze4J5FDGktlMI5u3kRfAS8FlLKH
	 VWx/B04VyxT/tfXFm/raZd/1X1V16Jkl+bficLcwwbOf2uIfnHW8dGsQshhzFGRWvqFAI
	 WUaJeeEiFbZwX7N4IC6Bi8n4c5dIOGv2KG3eCA9EK7cJG3RICG4ZxdtGtSmHoNQM34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn9KTCqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13FF606A685;
	Fri,  1 Jan 2027 22:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn9KTCqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545CB1F000CA;
	Fri,  1 Jan 2027 22:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843227;
	bh=G8hr099Z5CrwLZFv0XKwPHD2VMqmEQ2ezS4RZYBtlkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mn9KTCqWafHvkJ2QB5uGybPS76VZ/JrQTVexzrg62xDUlBWJv3pTrWc4FL11FePoT
	 tj3gQOrzW54bvD+LzlEztQCzc5MvjIOLnE/HAmSYo8bPCFhXu1aO2mW4msqtngbD6v
	 aXd7A7ITYSrkW7z/2psfd1O7thVIdQcUVYcNAksGARQu3fYlOtJoXySNxj3i5YGZX2
	 l0xhuvaaZ/+6DLDY3j46NJcPhXulGJ2d+z+liBQIml1T7nCNwK5VADBKgqeFHeDfSU
	 oUER8vQhrrkSGFYA+GmHNtLGCk5wZL0Q6+105lf1Mr/oOo7U57RqRR6EQeVLGcBCsr
	 R4tkBI1I++inw==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kbuild@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH v3 3/3] kbuild: Relink modules when scripts/gen-btf.sh changes
Date: Fri,  1 Jan 2027 17:40:22 -0500
Message-ID: <20270101224022.804008-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101224022.804008-1-sashal@kernel.org>
References: <20270101224022.804008-1-sashal@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scripts/gen-btf.sh generates the BTF of a module, but it is not a
prerequisite of the module. A full build does not show this: vmlinux
depends on the script, and the modules depend on vmlinux. A module that
is built as a single target keeps the BTF that an older version of the
script generated:

  $ touch scripts/gen-btf.sh
  $ make V=2 lib/tests/lineinfo_kunit_test.ko

The module is not linked again.

Add the script to the prerequisites of a module if module BTF is enabled.

Reported-by: Petr Pavlu <petr.pavlu@suse.com>
Closes: https://lore.kernel.org/all/0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: The changelog no longer names external modules, the $(wildcard ...) is
    gone, and the prerequisite goes into the variable of the previous patch
    (Thomas Weißschuh).
    Without the wildcard, a tree with module BTF enabled that does not ship
    scripts/gen-btf.sh cannot link modules: make has no rule for a new one
    and leaves an existing one as it is. install-extmod-build ships the
    script.
v2: https://lore.kernel.org/all/20261231143605.2207987-2-sashal@kernel.org/

 scripts/Makefile.modfinal | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index c57e7e1a8c751..a4885a388703b 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -77,6 +77,8 @@ quiet_cmd_btf_ko = BTF [M] $@
 		$(CONFIG_SHELL) $(srctree)/scripts/gen-btf.sh --btf_base $(objtree)/vmlinux $@; \
 	fi;
 
+ko-deps += $(srctree)/scripts/gen-btf.sh
+
 # Re-generate module BTFs if either module's .ko or vmlinux changed
 ko-deps += $(if $(KBUILD_BUILTIN),$(objtree)/vmlinux)
 endif
-- 
2.53.0

