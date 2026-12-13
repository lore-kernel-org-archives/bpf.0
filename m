Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201219;
	b=BQcqkFOrRyMbfQwV9kGHlhfoZBu4rLhfOMshPldbcnHt8ABY48RAG4S+h9yg/WYrnLRX
	 B6djSlAdKV+lsrluDumAtE7WmHkYDzKn7H4jHcFBaFyxBaYuL51Y/AKf2ENLoV3CEBwfj
	 cVuCHJdPzI9SPb1yFQqwb4vNFDBSlZO4HJ7fq0aMu8Ubyr/GArdn2lhLvYxm5dSPSlphw
	 XNLdi/JzukmFrLEVr/enbi5nf6lAHygEy3DjoC/JNQyYaRwZYFASKRDXqET3hpHhr8/yP
	 8Bi5+pvWyOlNG+DidLBumWiZmus3wP2zyKXVprVyopA7TU0Id6EfDMw/NTOSn+LjdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eitF0iQY50/Jm9gH1+FzZ/wjMFdQu6+MMkxGVx1rbho=;
	b=WGmOvCDj5n8QJXJfQk3magpQWlebaCYrKehL++d/Der98C9J6Dck3CC1+rBwD1K+L1bv
	 a/8xa6PSRdE7EcHQOXh5ff/nOWf3p3iTqBQlcQZR43EXvWaRwZFSAyIvQ6HE+oc4MJk9t
	 /YJ98oyOdC8UnA7KTrKXOMTcaVKWz104JeNBoNQxzlZFZUY2kvlyV3FtNBKwvoKOzy0gQ
	 lglL8X3HIgC7TUUPj/VCndxJb8gk5sydGyPu9f2GaRq/HDUKeigfQgPe8qRZ7j1aUYngm
	 jusFxDxlfCX30TS61T9Ch1r+PlnB5UQmO3m5wlPdwLw/PjXcmDbxqOVJ99HRM5eGSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrDFqcwR;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A98606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrDFqcwR
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso6171335ad.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201219; x=1797806019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eitF0iQY50/Jm9gH1+FzZ/wjMFdQu6+MMkxGVx1rbho=;
        b=mrDFqcwRL9YouiXQzhORFTsfcpRe0xl51inFA97ubPqSe9ld9D3dVVUircuo4nyYk1
         ExLPPlcy//NkboqA6ZMs+ozH0VEDa9K4xgSC4oJSPIch2BMEnif1t7LEUeeTnxL926Xp
         sgoGwTX7j21rRiZPkIQTyOLMJRUmXQFENM3GZ9BO1nfjs+C++qIkoIdjyc/eWeV+JV4A
         AQo4832DnL5r88Hi7YTv4bSO2Ss9YX391Z+SJyNOY37bF4yeCGqypkUycyN2lQkh6ZWs
         nFFe4MhJ/DjQWZ94iTZrA2nw/jVPbQdWePnvHlEYWENeM9VBgOz3ohTyv/DhcIhgq+5V
         rI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201219; x=1797806019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eitF0iQY50/Jm9gH1+FzZ/wjMFdQu6+MMkxGVx1rbho=;
        b=h+0RRxRQwkDILHqZoGRNYP4RxIpNTExJS+rqIrTTsB3Byxl+L7bCSJ2sJaazawWBFA
         +BWwKttziAa3JksJStMIyassJY+5KdsGccPTyEIAEj68Y/u4tzhR3IyaQJ0iz+njOCp2
         kF1gHbGqWANWkaAoqW1FxbPExIOL5OHcxCQ/pZjSDck85ds3PnVi4IIw5p5iAaDoRLEk
         YCvjEUdpA50noAcqMMjMCV2ZLFTPgiSxshUv0b4/CWYgxLcUha4KVy2TM+4Ftavpup6S
         i+8dBhl0ZRqd32h3t8KGgn2OdAOnLs4CALN0yO7NrIGMgYzzroUHRX+MBkzvNmNP/ZTO
         xJkw==
X-Gm-Message-State: AB4q+uGARyJsrqCbz1NAIU33zCThdqVkl1VM02fGupa/VvEXCNzCxPQn
	ogAl3hyy+pdr1Jd0uPPDRAXx6GQ4aSpGaWxCSKVH+df/kC+nHd7g6apCpDLmIA==
X-Gm-Gg: AZFdTZflw3jo0jvw/Rzb4jroNA40ojO6Ev8pReefuSpv69L+/CSwX+qFk3btr0BghnR
	tiHt2kbleE9cFUDPOpPBEbC8LrKrtmKWh9eBTkilaJibjv62N2RZV7RSWOy6e0ULtcsKPAljAyA
	mFhTifecXbQ7IVQvTZYyv6mmQbJzQl5JxtVwHzHkr4HBZZgWafHFU6d/KPSv5pUpG/KGi/ijYgg
	By41gEHZwkUvQhWJMLjc74nQDiA7/4hegkujlRboKpmbQ2fVyC+Z5QqX80pMs0NOgEwkGJ+dt+n
	eosc/bHd3oKLxxu7aESE/77gAAp/4VzPG+0YDL6toNxw1OqQjQ2caImETyxhBm4cWfpsLSXnSgd
	O6KpebN7+8zQDZeMsnR0HjuCbCwlvt2EEEPX+2tEVM2sQWI51qa03VPpdjaNY44c7A+X5abFDW3
	paUdgnMeDHees9ryHRVDpVo3zZacKPYd9/J//gLk3xUK/dXC+b5khU5lF1mxN+s6Q89BHpHy0XB
	jd4/7bcerrBp6js/Drm6ugcnx1fxR98VGDbnKuVkqz8FzrkrUhf/R8HUDvwI2JHr+9rZ26xIypp
	ln+vUmL4RPbj5d9ok+fsjQkpj4vqQY8nQmi1MlNOoAML87P6g+plrpGCWfphPQ/EBfN5jX7/mlZ
	Gb9DtYBN91Yh2n5LkSFjxj/2CL99HwxaZFauWrVbgVKf3H13vOVI7MIabrfPsjtssnlG67Qs33g
	==
X-Received: by 2002:a17:903:2ac5:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f49f5ae654mr42009085ad.45.1797201218593;
        Sun, 13 Dec 2026 14:33:38 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c03fsm22919015ad.60.2026.12.13.14.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:38 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 21/22] selftests/bpf: Test fmod_ret tags in transactions and writeback
Date: Sun, 13 Dec 2026 22:31:25 +0000
Message-ID: <20261213223126.3689016-22-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Add these test functions:

  a ->writepages() callback                  no tag
  f() with a jbd2 handle parameter           no tag
    f() handles the errno of
      +-> a callee                           keeps the tag
    f() returns the errno of
      +-> a callee not in a table            no tag
      +-> a callback in a table              no tag
      +-> a request handler in a table       keeps the tag

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/fmodret_retval.c |  6 +++
 .../bpf/test_kmods/bpf_testmod_retval.c       | 47 +++++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
index 19712456bcc8..1dd9588c95e2 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
@@ -50,6 +50,12 @@ static const struct {
 	{ "bpf_testmod_retval_user_visible",	"-34,-2" },
 	{ "bpf_testmod_retval_cond_warn",	"" },
 	{ "bpf_testmod_retval_release",		"" },
+	{ "bpf_testmod_retval_trans",		"" },
+	{ "bpf_testmod_retval_trans_returned",	"" },
+	{ "bpf_testmod_retval_trans_handled",	"-34,-2" },
+	{ "bpf_testmod_retval_trans_callback",	"" },
+	{ "bpf_testmod_retval_trans_request",	"-19" },
+	{ "bpf_testmod_retval_writepages",	"" },
 	{ "bpf_testmod_retval_err_ptr",		"-22,-14" },
 	{ "bpf_testmod_retval_no_branch",	"-14" },
 	{ "bpf_testmod_retval_pointer",		"-22" },
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
index 8ebefe7f6781..df3aff63e724 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
@@ -5,6 +5,8 @@
  * which it expects. A part of bpf_testmod.c.
  */
 
+#include <linux/jbd2.h>
+
 /* bpf_testmod_test_write() calls it and returns what it gets */
 static noinline int bpf_testmod_retval_called(size_t len)
 {
@@ -174,6 +176,7 @@ struct retval_ops {
 	int (*open)(struct retval_obj *obj);
 	int (*reset)(struct retval_obj *obj);
 	int (*stop)(struct retval_obj *obj);
+	int (*update)(struct retval_obj *obj);
 };
 
 /* Their callers decide which errors are left. __LINE__ keeps GCC from merging them */
@@ -209,11 +212,15 @@ RETVAL_CALLEE(wrapper_name)
 RETVAL_CALLEE(wrapper_u32)
 RETVAL_CALLEE(user_visible)
 RETVAL_CALLEE(cond_warn)
+RETVAL_CALLEE(trans_returned)
+RETVAL_CALLEE(trans_handled)
+RETVAL_CALLEE(trans_callback)
 
 static __used const struct retval_ops bpf_testmod_retval_ops = {
 	.open = bpf_testmod_retval_open,
 	.reset = bpf_testmod_retval_embedded,
 	.stop = bpf_testmod_retval_stop,
+	.update = bpf_testmod_retval_trans_callback,
 };
 
 /* Its result is ignored. That does not count for a callee which is in a table */
@@ -294,7 +301,13 @@ static noinline int bpf_testmod_retval_release(struct inode *inode, struct file
 	return file->private_data ? 0 : -ENODEV;
 }
 
+static __used noinline int bpf_testmod_retval_trans_request(struct file *file, fl_owner_t id)
+{
+	return file == id ? 0 : -ENODEV;
+}
+
 static __used const struct file_operations bpf_testmod_retval_fops = {
+	.flush = bpf_testmod_retval_trans_request,
 	.release = bpf_testmod_retval_release,
 };
 
@@ -316,6 +329,40 @@ static __used noinline void bpf_testmod_retval_warn_unrelated(struct retval_obj
 	WRITE_ONCE(obj->value, err);
 }
 
+/* It runs in a transaction. The file makes it a request too, which does not keep the tags */
+static __used noinline int bpf_testmod_retval_trans(handle_t *handle, struct file *file,
+						    struct retval_obj *obj)
+{
+	if (!handle)
+		return -EINVAL;
+	WRITE_ONCE(obj->value, bpf_testmod_retval_trans_handled(obj));
+	return bpf_testmod_retval_trans_returned(obj);
+}
+
+/* Nor does an entry in a table */
+static noinline int bpf_testmod_retval_writepages(struct address_space *mapping,
+						  struct writeback_control *wbc)
+{
+	return mapping->host ? 0 : -ENOSPC;
+}
+
+static __used const struct address_space_operations bpf_testmod_retval_aops = {
+	.writepages = bpf_testmod_retval_writepages,
+};
+
+/* In a transaction, a callee which is in a table keeps its tag only if it takes a request */
+static __used noinline __no_sanitize_address __no_sanitize_thread
+int bpf_testmod_retval_trans_ops(handle_t *handle, struct file *file, struct retval_obj *obj)
+{
+	return obj->ops->update(obj) ?: bpf_testmod_retval_trans_request(file, handle);
+}
+
+/* The pruning for an ignored result stops at a table. It must not hide the callback above */
+static __used noinline void bpf_testmod_retval_trans_caller(struct file *file)
+{
+	bpf_testmod_retval_trans_ops(journal_current_handle(), file, file->private_data);
+}
+
 /* PTR_ERR() of the ERR_PTR() of an inlined helper */
 static __always_inline int *bpf_testmod_retval_slot(int *buf, int idx)
 {
-- 
2.55.0

