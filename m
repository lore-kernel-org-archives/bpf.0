Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061163;
	b=WGqYJVFjjEme7uuVk020fP6o3/tPk2IuPTYEOfjsMCaEtp8NKPvPMLiJZWnLs0encWZ3
	 ekYB5VSMP4XPFYs7ziPkPBLChJxsCVeENnUc16RYMAyxPoywiVMRqUhTqwz5SVufFhvJx
	 A9inJGthEy7gGDnvk6sTUABCtmp+jtECHxquOVbrU87ypCy9fwXHwnx/glDY7r3gsZ+Yq
	 hlfmwOXcT6MxP0lZ4W/2FlBVNO1qbNT/CK12UjrUGu2XXj3hEmjwrnSH+rKKHc6aGpQ7s
	 OGWEfF+uk5vx1IPM8rcts5iRt9NXSyTeu7X4rIFvjSeQFuF/Lq9r+EzWA0YKfoZYtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AVD2aldpSFBeoLVOyJx9i0A0G3oAN5aKyhScB9xjaWY=;
	b=jxpUqAx1LVB+KG4FMxUaQA9/hMDRU28tqOn4JhgL11j+3Gky0xhpKOsCCDgOro1OJmTH
	 J7HySsGrbG/0Kynl3JglO23P3hvVLHV3ubNBlMAsN4UdRUuM9Ic089qCXH3+B6HBqzTP5
	 97L+nLQX5zUsEeF+GLwyAnx/khUAYurza1XQjZMBSRpxSTDlPa/5ae2GxQln4hQixF9Bs
	 Dg+4c4c6K/73yjxPUpf4nzhzQVmL5X/gJlBGNaM2Pv5gXelm9hfZl4wAvR7CjCJLAQwQC
	 IccaOmGyw5FHDh58klzcTFuoKECfIGwbZGq+/t4HfvfKYk4AYvaUgyChzp/Y2Fw1zHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RydkJL80;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4C1606A329
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 17:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4C1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RydkJL80
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so105187715e9.3
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 09:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061162; x=1796665962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AVD2aldpSFBeoLVOyJx9i0A0G3oAN5aKyhScB9xjaWY=;
        b=RydkJL80GOOsaA9fQWjCIpF92IVxokZnPUY/PXFg9AEzpQMBJV+JwahDIC3mXp7FyV
         2bkKCmQFuEuJ7sQVTY9NtSZ/DH7KPzpaxOcLpPU+FdhVSdLns8BlLS2681SaxNxM+2Fe
         v+Cz+6H4Lny2CVcvKCb4asqYCPR7WFbc9lIedtcgTODsjNbrDEs12JEChfLz5obAa7GZ
         7/lJsBrj/UrBQbqm9KUBKMi+vjZK+9NGF8NarvkDDZePSIeq0fAU5UCzVpaMLoBs0mv1
         fNS9PwXvEzi5r2cW1lgJ3JHSiCvzbe/cZsgHaczXU7LCPN3VkW6lYqH4SOj3x/Jizrhx
         /UbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061162; x=1796665962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AVD2aldpSFBeoLVOyJx9i0A0G3oAN5aKyhScB9xjaWY=;
        b=oAxtmEVXxWRAZ8b5/DLXhndk4laRCBqMCEsFGYlfzd57oT0Wj0OcBt7YJpjH1LC1QZ
         kDUrxJ549aT3JzBHrMHDLXURkN04ijGQ6YTChF6BEBClaaEsoSmsJmdzA40KroLF+zbO
         mbdcm9/0HwxoJ728kloUPMH9NYHigETUNB4ts1Isr5VTIdYhDU9ldSTyKMg5VWzzq2Se
         rCFD0YSnqYaqjyTQZ9WSL+vB2HOQERkebxjGyi71If1+Y/xH/KcICHAZRyEMbp6p5gtZ
         nA8pDJv7kLqRU47884FNDE8zHykgwwlNb1o26UcJTR3iQ9/LSZc1D1Ram2+UWsaoCibH
         PJgQ==
X-Forwarded-Encrypted: i=1; AL+hErG+AgVmYFkXqdsU423KxQs16IzhrrAe7J0UyKFSSI46LUZHxZHYnKIoOP/gEmk1eHYfYT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3aJjK3WwGDw375OLMLG1cE+sW8/71TTi1mGZ7ocYqwY1F6wIr
	XtxAEJdAjKqci0A7duNTthlhlgFe56+DytDzekQzACElEAhqaYOu6+dr
X-Gm-Gg: AZFdTZc9wfJGfi8DZAy4hzHJ/+2+V+H/E9jUQSLEpkdBfjip5b1BFBR/wOjunXYctxy
	O996pofvGwPLNBr1BzXxHz1ZT+/eeuwM7gIzXNzrQRrOjZyFOCdFYKEoh3eYlShpx/fiWVMcAMi
	v2rqhyJ2qYpO/eWfdeE8rMBIJmTqwwcBa/mZ16rM2460Jze+QQD87Ziu7OSyWqn/ML+2vWl9WX4
	beWVQl6PvD4AiJjZHIKzQqleoupuNBV2P3WH3p9ufd5eiXOhv4uSiQYeH8f0WyZ5nvAo7oKVoI4
	D5U7tct6cNQvndzB10lsLZvi62MjJM/a0N6L2KHLKUnYrVmqemEhC5AqOvGaGNFIVyTFUy2ZdT3
	+1FSCVMKDNVsupTpLPTieeFI/OCOTdl1erlzDfHOFYbajblJvVlcbnAyn/65Vz6t4oSX6uLPxcu
	P+dqgISB2GEut9UKmf1ZDkQBHA7uGBHZ31dJZkYz9P8f/fXmWBnRAIAnj542iOeaj1RVgOW3fmy
	Em/mQwIoASDZD6s+JpzV+eG0k3sv9FuO5Q28bj26y2HcJDKoU1EckfuW/TID9hhHYQeZjc7AeNF
	j2yKCiwuYspWXfjJNvieKkW+qbdr+9KRJW1ahTQ7X6Mx0AU=
X-Received: by 2002:a05:600c:3ac9:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bb887e068emr697538995e9.3.1796061161617;
        Mon, 30 Nov 2026 09:52:41 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55159452f8f.45.2026.11.30.09.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:52:41 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	bpf@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 3/5] resolve_btfids: Do not tag seq_file operations
Date: Mon, 30 Nov 2026 18:04:20 +0000
Message-ID: <20261130180425.150703-4-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130180425.150703-1-a.s.protopopov@gmail.com>
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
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

seq_file calls ->stop() after ->start() failed. A program which skips
->start() with an error leaves ->stop() to undo what was not done.
kernfs_seq_start() returns -ENODEV with of->mutex held. After a skip
kernfs_seq_stop() unlocks a mutex which nobody took.
ipmr_vif_seq_start() does the same with RCU and warns.

Skip the functions which take a struct seq_file * and return void *.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/bpf/resolve_btfids/fmodret.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index daf08a4b0204..8fa63cbfd303 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -89,6 +89,30 @@ static bool has_bpf_types(const struct btf *btf, const struct btf_type *func)
 	return false;
 }
 
+/*
+ * seq_file calls ->stop() after ->start() failed. Its ->start() and ->next() take
+ * a seq_file and return void *. A skip of ->start() leaves ->stop() to unlock
+ * what was not locked.
+ */
+static bool is_seq_op(const struct btf *btf, const struct btf_type *func)
+{
+	const struct btf_type *proto = btf__type_by_id(btf, func->type);
+	const struct btf_type *t = btf__type_by_id(btf, proto->type);
+	unsigned int i;
+
+	if (!btf_is_ptr(t) || t->type)
+		return false;
+	for (i = 0; i < btf_vlen(proto); i++) {
+		t = btf__type_by_id(btf, btf_params(proto)[i].type);
+		if (!btf_is_ptr(t))
+			continue;
+		t = btf__type_by_id(btf, t->type);
+		if (btf_is_struct(t) && !strcmp(btf__name_by_offset(btf, t->name_off), "seq_file"))
+			return true;
+	}
+	return false;
+}
+
 static bool excluded_by_name(const char *name)
 {
 	static const char *const names[] = {
@@ -347,6 +371,8 @@ int fmodret_tag(Elf *elf, struct btf *btf, const char *deny_path, int verbose)
 		/* Skip functions which take or return BPF objects */
 		if (has_bpf_types(btf, t))
 			continue;
+		if (is_seq_op(btf, t))
+			continue;
 		/* Skip kfuncs and helpers which escaped the previous check */
 		if (bpf_funcs[id])
 			continue;
-- 
2.43.0

