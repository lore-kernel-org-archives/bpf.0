Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504855;
	b=HEwVvRsI7GJZPpJn5eY/pQObdk++GyFoTKM9O6yGjGOIGwh5FbZKTaB9oQdIFUcXfxlt
	 GAlymJZd2HSXh7LS/l09uOiushhYXIuY49z70Ei7S3O9zp3wSxoWyAHmC2JlIXZYn0Y9E
	 EnfuKu6Ig6Udr8TwQ+RAa2aRxGvqCt1h5fk7CGetWuHTqXaTR5byekZlymGjLlm/Hm/AW
	 LZOWTJ7A3AaGZKukGmaJKeaVVCU4V6iWP+5vffvFsbVFaNopZgagVy3Sb4MUVaFHpXn7S
	 1AeefOO5bOuTyJvn+qpTkM93JQXBOzS56jzY1AtLijEN9DsGc6MB+tnYNhJm79w84eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4qdOLiI8Zon67nwwWhx9+Xd1ooIXQ2HDIaxQkQyYplI=;
	b=SQHngeZqs1m6zUty4zPjCY4serfMTIyAkFDfAmJXeEAYookJy+LDT2eNKa6wG3r4xCAw
	 o5QjEwJE+vBMjJrFoy0cyn5AyzT+4mQBgCzxvIhoSiTuJUj2SsXKtGmwzjCQAltqQ9tKW
	 OQHyAAdYJaj4h/rDzCXhnNu9/3IO260+N8D9LSHySUhu4Mkud6VisZRpj2559S4imcUZ4
	 r7w4wJBGc24Fkk8Ma1kaiEne592itcBt6I/qjcNhkXSzzdMc9rEltUuPE4o1x+07igcU1
	 md1ywEKb/W93swZeAw60Ba677dB4I3IPJIwVcBkh7Pe+WzcA9aMHsgLdFv6HHg2Yv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/D7zkCk";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DBD606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/D7zkCk
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f269e335eso74038085a.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 02:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504854; x=1798109654; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qdOLiI8Zon67nwwWhx9+Xd1ooIXQ2HDIaxQkQyYplI=;
        b=N/D7zkCkOv6iWAQxkoMxu7CxHr+Rha/dr9N2J6NBUuVHjcwS/XBYQtCE/XR5nvIxfu
         jfgy/sLpX3qmpHXl9nckDzTGKZBijV56+btnY3N94873qlxZE4fNpKMRsk5RS/Ml/NkX
         I6Gspk66Scx0ZTgAJ6vmGdE6Syoj3Tesf3DMzEa5DMcqJxM0523BEipIZQhFlazfrW0p
         t/8653oRqf+LKoVfyuPLOjPO236NR7bQ4Ir8rCKhVBOQidSLGZ7SjJD9O6hDBZcwSDpY
         iDp/BcqAWdokMdxqmtFqpvdwM/OebYAgtuERjBpP8YfVpya0CynKQBnr/1Y68KqXE/rt
         IA9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504854; x=1798109654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qdOLiI8Zon67nwwWhx9+Xd1ooIXQ2HDIaxQkQyYplI=;
        b=aedx1aajZeMv1rX92aOHZDo5BfJzdDeWxOOEPTaLR1FN75IQ5n7G2mMYF99KZIlCqb
         RDsq+c/u9+x9XvE7g7fmOwrsWgbN97jE27tWnPFZiDcqiwzVM7cKYg/NnzFPYgdE60rL
         W2XZb4q2wlAsNFFD7e0oaaVfaeUmqEITdI3eDaHD6/9X9G8RwvLO3bSyZX1BnHmn4YEU
         LNTL3v83QOuG8pQBg+8GBO4iTtbEZZMtFf5bJDdLy/SMh5JKSfXp44W51rF1wQGAPyvB
         XSCEQGG/OBsZT7ae+GYx+8git+mNRb/1jEA6AySXFw3ZeN57qb5FYKZwwqCiJGskCYte
         l90Q==
X-Gm-Message-State: AB4q+uFrJZMb1q0V+8GDMJKbkXyAhUUGYGKgzCiSMcov+n9IMcOO6I2d
	aqYvDq6YvfXgpNvVQM8pZ9idgf/Z3BDkco7SW2VOfWzNAFNk5I7PSh6X
X-Gm-Gg: AZFdTZe7KYeSjElzLAaDoWkmYuOWz5nsx7zwNx1BJyxC9kQjACbBLa2b94fWJokxjLH
	98JdeK3r/0GaH9yUlESwME6XvddnkPF57dFZ/I7ymPcYtM/oyY8CZ8+29tr7K0308wQ418VCXbA
	plQi6kA2ZyuFEVFNL/5ZMlLHp3hjFY3AROA4XbajAKIqjQeqkS0p+J0j3ogxvztNrNkkHTQh6/d
	Vr+SljmohV+P7FqayoQNhb7O8sYymMGPXNTxnOdbJdZU3utSgZUdPUPNGLgWfF0Ifd6Tlus0POy
	j32yVxXYVMcRlXIBtS7mtS8SRz+dVgI63IBGYE37eoKekg0NrSvHbzt7z93wdcYMxLFvPCIFFPw
	zATPa45mWnA3KDI1e4+BE0SUNfCYbBqZVLKXLh/zWVrxUwQSYkfeI53nNxOAcVLZniNsOD09EYN
	Cbxpn/eGPUYnapzCv5KFLqtnPJV4Ei49cFDCnn1jk1HkMopM3eZrHlfVMhVHXHoBdzqEeRVuQu5
	aO6n0F1cI/CYjIxdhMDOnHoKx0ybJAEkvPP7f6RxXZeU1sxPcaIufxe01sOJVXuevu3k89lE+nD
	OFUsm/p0A9qk/knLHHy9hroJ0kGWWuXaptt88lQw
X-Received: by 2002:a05:620a:294e:b0:94c:980b:c2f3 with SMTP id af79cd13be357-94f0f7fbb02mr233667985a.7.1797504853551;
        Thu, 17 Dec 2026 02:54:13 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:7::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm388939885a.36.2026.12.17.02.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:54:13 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 02:54:01 -0800
Subject: [PATCH bpf-next v3 2/3] libbpf: Find fd_array_cnt and per-CPU data
 with a narrow BPF token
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
Message-Id: <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
In-Reply-To: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504847; l=2733;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=4ZdA3o9B/3HdRTOeNqTLVgo0/OBnuAtA6jss/vbIo4s=;
 b=zJ2zR4VB5n6BftLNuuLxBWZWLtw3I1/aLmudiehjvdB/enA9WSyePmuaQhjY1DB+uaarzXH9v
 DcLZ1vSaLM4ANvk1nBopCN8y698Cdr0gmM89ihNyJM8d7GvXliYAsyp
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

The fd_array_cnt and per-CPU data probes load a SOCKET_FILTER program.
If the token does not allow this program type, the load fails with
-EPERM, and libbpf marks the features as missing.

The kernel checks the attributes of BPF_PROG_LOAD before the token, and
a kernel without fd_array_cnt returns -EINVAL. Thus -EPERM with a token
means that the kernel knows fd_array_cnt.

Only a kernel with per-CPU data accepts a DATASEC value type for a
PERCPU_ARRAY map. Thus after -EPERM, create such a map with the token.

With a token, libbpf now binds the arena of an object to each program,
as it does without a token, so each program needs CAP_PERFMON and the
JIT.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/lib/bpf/features.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index 0367fe520a74a..f94a493c01c76 100644
--- a/tools/lib/bpf/features.c
+++ b/tools/lib/bpf/features.c
@@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
 	prog_opts.fd_array = &map;
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
+	/* the kernel rejects an unknown attribute before it checks the token */
+	if (token_fd && ret == -EPERM)
+		return 1;
 	return probe_fd(ret);
 }
 
@@ -696,6 +699,32 @@ static int probe_bpf_syscall_common_attrs(int token_fd)
 	return probe_sys_bpf_ext();
 }
 
+/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with per-CPU data */
+static int probe_percpu_datasec(int token_fd)
+{
+	static const char strs[] = "\0.percpu";
+	__u32 types[] = {
+		/* .percpu DATASEC with no variables */
+		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
+	};
+	LIBBPF_OPTS(bpf_map_create_opts, opts,
+		.token_fd = token_fd,
+		.map_flags = token_fd ? BPF_F_TOKEN_FD : 0,
+		.btf_value_type_id = 1,
+	);
+	int btf_fd, map;
+
+	btf_fd = libbpf__load_raw_btf((char *)types, sizeof(types),
+				      strs, sizeof(strs), token_fd);
+	if (btf_fd < 0)
+		return 0;
+
+	opts.btf_fd = btf_fd;
+	map = bpf_map_create(BPF_MAP_TYPE_PERCPU_ARRAY, "libbpf_percpu", sizeof(int), 8, 1, &opts);
+	close(btf_fd);
+	return probe_fd(map);
+}
+
 static int probe_kern_percpu_data(int token_fd)
 {
 	struct bpf_insn insns[] = {
@@ -725,6 +754,8 @@ static int probe_kern_percpu_data(int token_fd)
 
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
+	if (token_fd && ret == -EPERM)
+		return probe_percpu_datasec(token_fd);
 	return probe_fd(ret);
 }
 

-- 
2.53.1-Meta

