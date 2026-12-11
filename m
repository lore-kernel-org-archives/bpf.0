Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965008;
	b=AIyTLt0fD7EC+4CNgtCiKTCW/xKrOWJAiLkXTIBKtXW6DKFtyu1LUkhaSN7bKt9CJCKL
	 TeIH3HZKoGA/NVuKo8GO/3LkkONnxooq8AD7wh5upbeMezwc2SDSeSX+LwTR+MKcC/vLp
	 APJL2c6xugnwPMkxQ1mKUQLk5/vuZ2c5EFx1Li1g8WZrtgzA9EnF9Wgb22ibF18UmaTTy
	 BskotcaE3bK+/j6a5OmpKiBJhnH3Ih6BwCxhztyTsZ61KL2pK6GB+6EcpXYoNMPkonxlP
	 dHpBc50I+huiuzTVVNAI8xmgP2Z0iZ0KzNvhRWmNJVyo+4DdsSWXwglrphZvxxOkbfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qRXKP02SfQu4tc9Va1/tETHmXAq806fGF62l6/vaPgw=;
	b=fzm3Ioj7CYGqELM1kY2IAalK28DxOxIakCSAlA3kOpvKOjruuIYC50g2Lwjh7uO3KHMI
	 +qvkSLYGsFirlnW7R9383Itb8eGbmjMsRlst2T+ClTEfBlQzxqaZXRHQeJBfs3PVn62BS
	 MjQGdwNaH6yCm/+Gj30xJQf0og0aefmGQmRw1eXZ7CFb8AQFrkBrOOjeJ8nBsAyE2nCbL
	 +c0l9jw5UoTMgP4xGkTqO+xdmbxPRIQPdEKx02MSiMXj8I7TEmogUa9wVFjzGzFbXibQo
	 qR0W1UpdMV6MF/3NOLMso8oYJxz3W9pIooHsWTJ07hUglmN5QeP3NiI6HiDMT2LydzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnM85yzZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C957606A31A;
	Fri, 11 Dec 2026 04:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnM85yzZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796965007;
	b=OlI+oKVAKrepTA8KGy+BXwvdsw6F1Km4k5LsHOOb61+sTSsNdLsnat6LuM/RUe3o+n2l
	 TcxsAV0AbDeCnS2UvVH428k2dMr1BHJx7Al2C13AT72huBWToxIrA+PnMGsXunkwhy8bb
	 Nwul2V91qIPQRzgtwuxiEawgtc9F29KybE+QY88vQiFrshmSCKWAf3PYmQWhAax72oTNA
	 tnxcB01BT2ELS/GdDLiXS2pj3X/7gH+3Uoic2+WKncB+DQRet6lslEgQvLgW3yJ8p4Cwg
	 XU2Tbu2aQSPy/2XdUVlY6CLNKRUv3B/EmSLRM4HYc3dV6HISE+6nJjVmNZen+hZV4mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796965007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qRXKP02SfQu4tc9Va1/tETHmXAq806fGF62l6/vaPgw=;
	b=MlC+h5wRuM5eSvybeZzEXdGfrDYxuHnMqcaojCiaXPr55ucSP9sFFxvCNnnpOvR4BRmk
	 65HJVFKDlOUYxNYLaIDPI8WpL7d6NDgp/NJgKvdtx1IwqVkjFu3nayk5g1yborLtikxxr
	 6ljf8bmSjmckeOBzRiczvv3d76aaktshRZGRah0TYnwCz31BBApWECAHV3/D2Ll61vzl3
	 duaNuz0ROXvO6wjafPKyWqr47tOn/cLPwtIbrwzNi3rPmQO87kU10ocHnqWy4jma0E54a
	 k0uCHxhsx8JU4/JgRs5y37rz4gCrJVKbqXn1BBeo1qePe1o7/BDi0dwTFfIzgsJ9+tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 403711F00A04;
	Fri, 11 Dec 2026 04:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965007;
	bh=qRXKP02SfQu4tc9Va1/tETHmXAq806fGF62l6/vaPgw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hnM85yzZAQNtaksYFLFEK911D5gKYvIFixkzMJpZkdtf69/IZQEMcRWhyiJjRPyxn
	 saaIKcLhYjYLmqGueGhhmyux9g3TRIoGQZlMhB3e1cMj6ZdtrwABWWU12oLugDSmbC
	 0lPtOHaK8NTc2kSaTK4DJqHMAV9CzZ+OUiD2Fx3VUsDRHoZMKeFIemQzy0nmOW+XBc
	 dkCAtC2ebC58GdJije9Ixrrpxou49d3w/MUNHi33g7//izft9EiRYHj40/LzjS5KXk
	 I5f+FN4ZAXSvzoBn2gT7IWboajTlwwQ2Lh50OjfoY20H9rGX/RX9RV6TKNNg3xX1o/
	 8YSjIXmvr/qXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5CB5524D8;
	Fri, 11 Dec 2026 04:56:46 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 04:50:32 +0000
Subject: [PATCH 6.18.y] bpf: Reject non-negative offsets in
 stack_slot_obj_get_spi()
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-bpf-618-v1-1-1cbdb34e795e@certik.com>
X-B4-Tracking: v=1; b=H4sIABeBG2sC/y2Myw7CIBAAf6XZs1tdDivxV4wHHovFGGigGk3Tf
 xfU40wms0KVEqXCaVihyDPWmFMD2g3gJpOugtE3BnVQTIoI7RyQSWPw2qgjGWbN0Oq5SIiv7+k
 MPJIe33D5+fqwN3FL3/TSmipoi0lu6qpK8kvOd+x+/9/Dtn0A/S8Nz5sAAAA=
X-Change-ID: 20261211-bpf-618-fd8a271a6686
To: stable@vger.kernel.org
Cc: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>, 
 Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796964631; l=2763;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=GwR/rBR+KCpqw5Q0LkjPVUA3J/8EhYROQPVQheZhJE0=;
 b=4U8hF3yrTOu7FA4/J9+HaWPElG+W1oGCCD0GCQSuHJYykbRjmxtjfA6QMsc+8eR3b9UcN8hza
 F2/CMd4e6sZDbQ0R36w2uDrQQejmFTBDYAgvD2icv4M+WbRROhKki8Y
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>

commit 79a9172f3ab4ad8392c5e5c8944b9b7710ade620 upstream.

bpf_get_spi() computes (-off - 1) / BPF_REG_SIZE using C division,
which truncates toward zero. For off == 0, this produces spi 0, the
same index used by the valid stack slot at fp-8.

stack_slot_obj_get_spi() currently checks alignment and the resulting
spi bounds, but does not reject the non-negative offset itself. It can
therefore validate a PTR_TO_STACK register holding fp+0 against an
iterator stored at fp-8 even though the runtime receives the actual fp+0
pointer. An effectful iterator kfunc can then interpret memory outside
the BPF stack as iterator state.

Reject non-negative offsets before converting the offset to an spi. All
valid stack objects begin at a negative offset from the frame pointer.

Fixes: 06accc8779c1 ("bpf: add support for open-coded iterator loops")
Signed-off-by: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Reviewed-by: Sun Jian <sun.jian.kdev@gmail.com>
Link: https://lore.kernel.org/bpf/20260920210423.345636-2-xyx2021@mail.ustc.edu.cn
[ adapted to 6.18.y: context only, off already includes reg->off here ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only the context differs: in 6.18.y off is computed as
reg->off + reg->var_off.value, so the new off >= 0 check covers the
same effective stack offset that is passed to __get_spi(). The changed
line is the upstream one.

Tested on v6.18.67:
- x86_64 W=1 build of kernel/bpf/verifier.o, base vs patched, no
  warnings; bzImage builds for both
- booted base and patched kernels under QEMU/KVM with BTF and loaded
  a program that creates a numbers iterator at fp-8 and passes fp+0
  to bpf_iter_num_next(): the base verifier accepts it, the patched
  one rejects it with "cannot pass in iter at an offset=0". The
  program was not run.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 kernel/bpf/verifier.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index c21799fbaf34..8a364090da9a 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -683,7 +683,7 @@ static int stack_slot_obj_get_spi(struct bpf_verifier_env *env, struct bpf_reg_s
 	}
 
 	off = reg->off + reg->var_off.value;
-	if (off % BPF_REG_SIZE) {
+	if (off >= 0 || off % BPF_REG_SIZE) {
 		verbose(env, "cannot pass in %s at an offset=%d\n", obj_kind, off);
 		return -EINVAL;
 	}

---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261211-bpf-618-fd8a271a6686

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


