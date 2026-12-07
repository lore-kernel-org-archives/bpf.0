Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670835;
	b=0dWp888QxKBzPA656I1Afv9AKxLFJPyTO2aek2YhpEjA/hbFQ3qE5ILkfzx+QnEIEhuH
	 H968fw4XkFHrh5KiWOjxSbqyW4PeCRSPuKe0hsaRHi4XhnuHApdUUuLwqfnO/SbdPFdtc
	 t3b+j7aHACR285iOdE9vEUgQ2RU5xeKK5SiIu5SxlfCSOgxT26vdSXm8N8B/VQHehisIN
	 SD/TEqAchy0aonNoYCKG7chHm8ioa+Jd9cwRGCZpKbv9jTWKcNtIHxKjpMkcBzpx9oS/0
	 smycvIlp9iLWbPCzl3cGnw/twkFkqONpvQp7CJGsoBCKMNHimgJBbUgcAMmfmorR04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bRwFaKvOslhPmbyXqxYYsBkDUUiTPbRWefrX/lFuGEo=;
	b=3vzfXqBD2t7KYuI60eRA8c3GREphIPKVhDq2rbvU2VAq+QZ+EaT3eh6dKB+1hnIiNi8Y
	 aJ5K65KO/Yfax9DenlHDEzQEaJw5CdcafK/KmA727rL9IVXkQjBgZ8x60aOl4nFXuuGsj
	 A1dFCiR2Pus3/+53411LlGbB5yFFkVfiSyJGjS196HQXwcpg0kc2JlAeJ2bYjHbnZHGYi
	 KryHWANAs+8+cyBWEVFLJ/enepqmLJx2eyKI++xcK8ETkqrz5mWOH8KCX1ZlVq7b9f6MQ
	 73KpM5YHkFmNuW1ZaF7eaA5dkyoluQ51OErhNscrnKaeE7VnrGMdYRX9n9TCwpjFHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=e7886d9Q;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0B8606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=e7886d9Q
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1625715a12.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 11:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796670834; x=1797275634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRwFaKvOslhPmbyXqxYYsBkDUUiTPbRWefrX/lFuGEo=;
        b=e7886d9QjJ91VaEqDqHfkyNjy/JZDMZJfpwZHy0KjSnUgQuR16HCBQ4rqTsVVNZp6E
         MI4JW3IsOb4Ahy2cXzU6bZiaL1b7U2VdpvyiB/B4XBXk1UDyTELlgD4PcpENd+EgYpCu
         qzlq7qMXKrIH4/sdbqNNgYuK8719PWc7kmijN9dEfF2mnQJTVrjrkmDDICKWehTZAnI/
         108NkcKSzuJNy2otZjrTfnN99TSUncp7Rb0eFH216tzDBqKXzPnU6ZHVBUHiTeX3AVm9
         m+pI/vp2bs1naYoi7DT97p5zCPCl/8HDzy8eOxzmvfLBPevHEH9uigDv4h6ogBYlI3Ka
         7uSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670834; x=1797275634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRwFaKvOslhPmbyXqxYYsBkDUUiTPbRWefrX/lFuGEo=;
        b=cr1wjBgr/GJMIYHTdAn2ZqYOgP7pWzm3vzAZQ1csq4oPIcQM7sIoNtFa9SBMOVBcBN
         w9nrZzqPNVOGj8Rf95D7koLK2qw01OR1qIBGdanfnRy6dgud740Bd3+991xMhkS7nM4A
         VEwHdSdLCxsidlAVzSVVojX1TnojmjKy739qdPB8wsrbbD2gRbQFqe1vQxj+RnHDydPw
         y/78f/2iRn9CZdWFJE9Ao0GHJF36NU1wMEKlislShCV37NUcPlYWVaJUb6aaHIdX/5CM
         k5xfQ+wp8tdK9+xbFbmHtpOAK5EbGSROzq5FadwjzPXNHc9uzF4IrLXoNoe7AEoaa03t
         RulA==
X-Gm-Message-State: AB4q+uE0HL+8Ar32vWl0etJkMp3tjqJo5e39g6zcq9QLfv+X2KMiNqlH
	Ep5v07Zb/nOsgQaBGAUY98vE43oZqAP8+9YQdcnpuDhX8HWeSUcgVwCZCmdGxKhCuCxMMQulLlr
	TNWkjN2I=
X-Gm-Gg: AZFdTZcT6WEBAuKGIyUBvWiY509DE0t6+yKkFKig86DYJ1+7NOhIsXNyapENOypERw9
	q9uTcX7EueUAMpRGW204GfRkXpb3wv4sa33LbJb8BAwuFmvVU8Me4RHW0NYxtbZp2/6gtTJqRKR
	WpmfhuL/stCCAz6bhirIeIhhAXTpei1z37u3/FikOWP2oZHW63CXKNT6nrfyymjxSPmWB0BBCVr
	MuL2vX7HNOlK4mXFFQPj9KxPBvrWaHndVT0HBr5tk9Ptn5LBVfscHaq+uMRFYK6F26h5Vv6WD/b
	qXW7fVcH/Bf8ESLblPcChlU0FmJQwDK8yQc3NBaX3S1nZcG2+9X6HDd0B1qPb/FNXufq0nONKmS
	7bPiXFta9TO1BK/KdYqZ3wgN6x2Qp/LHXFZT1PUr1irSvZA6Hqi/LSNSEuJDMd7gVf4VIU4ZyCD
	O1quO3EP/l25kH6DJ0R1hCpnPrhul04J90Tw1+Uqstyy0sci+hUxIqzA2j9RQfaRcwuvbN/6dEj
	ZykQ6VGBUa5UJJFgbmXY+0X8kSv6fxRaEc47piZpMgvApNg4bt7AAp8qDMZ222DwGp8tQtT+wds
	CR2Ni11jrIYgrP+LPg0/pIoJQPLfVPLGMbsXMf99jnrO4sa7UkZ6ZSpNP9ckYncC/cjDAIuR2sh
	PyCyqHlz+ILW1d3nMtbJosxgLMd+PGYVvVVJ4tna3Oo3UrB8B
X-Received: by 2002:a17:90b:4fd1:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b5e064f5f2mr10352970a91.43.1796670833968;
        Mon, 07 Dec 2026 11:13:53 -0800 (PST)
Received: from alpine05.ht.home (107-190-31-93.cpe.teksavvy.com. [107.190.31.93])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8849sm527671a91.8.2026.12.07.11.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:53 -0800 (PST)
From: Emil Tsalapatis <emil@etsalapatis.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf v1] bpf: Deny tracing RCU read helpers
Date: Mon,  7 Dec 2026 19:13:39 +0000
Message-ID: <20261207191339.4929-1-emil@etsalapatis.com>
X-Mailer: git-send-email 2.54.1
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

With CONFIG_PREEMPT_RCU disabled, the compiler can emit out-of-line
copies of __rcu_read_lock() and __rcu_read_unlock() that the verifier
allows as tracing targets, risking recursive trampoline entry.

Reject both helpers by name for single- and multi-target tracing
attachments. The inline helpers can have zero or multiple BTF IDs.

Fixes: a0c109dcafb1 ("bpf: Add __rcu_read_{lock,unlock} into btf id deny list")
Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>
---
 kernel/bpf/verifier.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e7013ed8cadd..0e103df6cf40 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -24299,6 +24299,16 @@ static int check_ext_args(struct bpf_verifier_log *log, const struct bpf_prog *p
 	return 0;
 }
 
+static bool is_rcu_read_lock_helper(const char *name)
+{
+	/*
+	 * BPF trampolines can call these helpers. The inline implementations
+	 * can have zero or multiple BTF IDs, so match by function name.
+	 */
+	return !strcmp(name, "__rcu_read_lock") ||
+	       !strcmp(name, "__rcu_read_unlock");
+}
+
 int bpf_check_attach_target(struct bpf_verifier_log *log,
 			    const struct bpf_prog *prog,
 			    const struct bpf_prog *tgt_prog,
@@ -24596,6 +24606,12 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 				btf_id);
 			return -EINVAL;
 		}
+		if (prog_tracing && !tgt_prog && is_rcu_read_lock_helper(tname)) {
+			bpf_log(log,
+				"Attaching tracing programs to function '%s' is rejected.\n",
+				tname);
+			return -EINVAL;
+		}
 		if (prog_extension &&
 		    (btf_check_type_match(log, prog, btf, t) ||
 		     check_ext_args(log, prog, tgt_prog, subprog)))
@@ -24732,10 +24748,6 @@ BTF_ID(func, rcu_read_unlock_strict)
 BTF_ID(func, preempt_count_add)
 BTF_ID(func, preempt_count_sub)
 #endif
-#ifdef CONFIG_PREEMPT_RCU
-BTF_ID(func, __rcu_read_lock)
-BTF_ID(func, __rcu_read_unlock)
-#endif
 BTF_SET_END(btf_id_deny)
 
 /* fexit and fmod_ret can't be used to attach to __noreturn functions.
@@ -24930,7 +24942,7 @@ int bpf_check_attach_btf_id_multi(struct btf *btf, struct bpf_prog *prog, u32 bt
 	if (!t)
 		return -EINVAL;
 	tname = btf_name_by_offset(btf, t->name_off);
-	if (!tname)
+	if (!tname || is_rcu_read_lock_helper(tname))
 		return -EINVAL;
 	t = btf_attach_func_proto(NULL, btf, btf_id);
 	if (!t || !btf_type_is_func_proto(t))
-- 
2.54.1

