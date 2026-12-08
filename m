Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719804;
	b=TAMUDqVN7SjoCnXnhj2aWVDy/jkSe2Y6/sz4zaWjdaaD42+X8N1igAPIWzZjpepahCbm
	 G7prkwxY8KXdlieFOr4kLIQqOKchQ87gH5rU0Uu+tuX+zzmmoyOhaKNxUHp0rA3ax1Nv4
	 UviUxxMgAcdOE70Z8KcJjmhmpvnRj9SzPi+X7YMYSLaCQmHQaEelIfz4RkMuyxAFElp6H
	 /KuyfAQh264wrWaI617cIeJkbFcmA3gRzd4cfYUFHqvcojuScdrIuxvo+NlS37ehcp8Em
	 z0knAIrEi3h9U++5DKoJma6T5NtjlDXrPDgSsBIIzJ+QeOTsPbbGfWX4g8GcR6EPTbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=99pjGbg4Hz0n+kXXYjnbmtGjgP9d0EB85wYLxHNQo5E=;
	b=PoDKmObRmAsYRSoqyoa3ovLdIkouz77IlZxJot1uBadhqTCr3J1M15y0Yb7KsxaKU40L
	 riXEqUT0XgS7qsqTC3XLxw2gyFZ/ExOBvDSHcJGvFBT5CBl1SFQZlphKaqQRnzcle5aoT
	 CgutbB9hLQkKIfl6pIuEyxejYFLsO5F5F7YiDqhQfXMg3MmqnAc9tqSjURZ5PysnEpXp+
	 G4Tq11UnP5BsiJlcXO+kCkBrugMqKP1v+rvyLLGbYH40z+rtz8febzDaIJCxot0kKYBIS
	 G0TF1YCaQ8tNAOlyV8DQNbvmLLC61bc/QAhmKZOrNn8l4rp/1tBzTv//B1TpfsKUB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM4mVotH;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D663606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 08:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D663606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM4mVotH
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2585757b3a.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 00:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719803; x=1797324603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=99pjGbg4Hz0n+kXXYjnbmtGjgP9d0EB85wYLxHNQo5E=;
        b=WM4mVotHubFKcucrhppoAJeJRh8WAyhL6IW1bIU/wTtMVsJTNb8AR3D9YJ/G90V90F
         ROij5hWjxjY0/p6EugrD3rrOpxclHqWZ0Cfe7K5hS0fl+U1whQ+ukbfzOcJs3tyrpfQ8
         k/mm+aCoMKoZ/9UWyeL/P4A6d9zcN0mp4Y/c2Js2/kKywRVVt+BdYSP2ewEXWoAijyBB
         qIEe9K8fK3ug26QraM0vs3O24PAxeXickPUmrTxFVo1YrTnbRWY3HoeGPOAW4zDKsC92
         bpVrlpKAUhzBQf/OsQOzWdkoer8bz9iSUItW7/fYKoKSE3DBGHSiZQrth1h27j20+1f2
         oxBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719803; x=1797324603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99pjGbg4Hz0n+kXXYjnbmtGjgP9d0EB85wYLxHNQo5E=;
        b=Yi2HsNEJ6kwsCd31dDqLtRcHxEKUB0AMvRmr25yNnAHMobVm7sjiyT0b5Ns/D2tfh5
         sre/BkdYrQ4n6fO9MqpLVjUKAJoM6S+2UNdsIVOCWQhQwRIdxjPiedFYjg6PNk/B5AYy
         8RTB+sZy1cirqv7kgCCC+o7WBi3mrX4b8Dw3QWLm9Sx7d7rxSBHze5ll/Q/sQHXGehJC
         IA40qjnQiseMLArnnhImMDq5tr+RuJ9RITBJ27GfzXyLTmsnRQHVHdSqSe4GIP8Lf9XL
         sTuuqqwb5IOGjLbgCOHSZjIpTQOZXTKx+FRZ8IdH4lv0YzpUItNs5xhAP66YzNImj9CS
         jPyQ==
X-Gm-Message-State: AB4q+uERQM3fqeaACuwKUx70p7fhR2plCQtLd9ozMZHhJ9ZDXkygkZOd
	U1zVtOg8DgnJW7Pxka2gFRmjeaRH6K2+OVdKPgz/zgLqmy6jbRcCXWnL5Zpj+EtdwbA=
X-Gm-Gg: AZFdTZc5q9gHmNfUzLxpmJ3o74W+L9EKBILSeJAxsFYsXePht69HOzBIAeykIpJzjku
	6diizBKiMkrsjt/dcOWJBwPyC1vmKATVuQBgJCiLYLGdckpK/A0+PZIEYr9SPaGCWs54ceqmWzJ
	3VUQk+6q/5b8ZI9TIAheZkQ6FzlZtOsTmagvpkyVqIHd9qgakC7mjBNXjhg1cnLyVt8SDuiOtJY
	u4JzHWiAFQ6A3EdzqjQA0yHMrGtNquAfuNG8aBBtwn6QsTswvT1AJKyNtNZpr9hYKHmLE/rEexK
	p464sZ2hmIKW8PSCZOojiIO6WW2+jzsUk2LZ2Yfl1Iyh5r5McMAwiNGVucgfvjwseiDvlz/vgI/
	Am+yX2Yx/oflRpPvmc3/+UkU997b3P1ooKUG7C7bzj24xiigCCZ0sTrljSLzaUxkkLCvT+sXmbd
	GB3Z9qgYumsZaE4UP+Y6uRIiAqAzOUw+lUXOLuKUgBylVdXV9MiYLnW+z/sl6M7zB9g+mHgdMav
	uU9ym+yiYn5+zd45z+PjzR7X8UKtYc2wfveeAL08ss8wG0E1JFZBN6/mzm79iA2Vnl179fslnVj
	z24e7CjaR5shiqRuGrbtlH5KVXCuspMcHNJQNpM6vlN9ri5YmpPH+WsnLql6QvFcK0NdbMWTiqq
	Y32xrT06Num6vooeW
X-Received: by 2002:a17:90b:5607:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b5e063ec3bmr13264532a91.10.1796719802954;
        Tue, 08 Dec 2026 00:50:02 -0800 (PST)
Received: from secrnd-cstp.tailb7f510.ts.net ([125.131.91.97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf17e1sm3171251a91.15.2026.12.08.00.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:50:02 -0800 (PST)
From: Sanghyun Park <sanghyun.park.cnu@gmail.com>
To: bpf@vger.kernel.org
Cc: Sanghyun Park <sanghyun.park.cnu@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH bpf-next] bpf: Fix target BTF use-after-free in program info
Date: Tue,  8 Dec 2026 17:44:44 +0900
Message-ID: <20261208084452.223986-2-sanghyun.park.cnu@gmail.com>
X-Mailer: git-send-email 2.48.1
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

bpf_prog_get_info_by_fd() reads the target BTF through aux->dst_prog at
function entry and keeps the pointer until it fills attach_btf_obj_id.
During the first freplace link attachment, bpf_tracing_prog_attach() stores
the selected target in the link, may drop the load-time target reference,
and clears aux->dst_prog under dst_mutex. The saved BTF can therefore be
freed before btf_obj_id() uses it.

Move the target BTF lookup next to btf_obj_id() and hold dst_mutex across
both operations. This serializes the read with attachment and keeps the
selected target BTF alive through the ID lookup.

Fixes: b79c9fc9551b ("bpf: implement BPF_PROG_QUERY for BPF_LSM_CGROUP")
Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
---
 kernel/bpf/syscall.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5e..6f04d8bbc679f 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5427,7 +5427,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 				   union bpf_attr __user *uattr)
 {
 	struct bpf_prog_info __user *uinfo = u64_to_user_ptr(attr->info.info);
-	struct btf *attach_btf = bpf_prog_get_target_btf(prog);
+	struct btf *attach_btf;
 	struct bpf_prog_info info;
 	u32 info_len = attr->info.info_len;
 	struct bpf_prog_kstats stats;
@@ -5633,8 +5633,11 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 	}
 
 	info.attach_btf_id = prog->aux->attach_btf_id;
+	mutex_lock(&prog->aux->dst_mutex);
+	attach_btf = bpf_prog_get_target_btf(prog);
 	if (attach_btf)
 		info.attach_btf_obj_id = btf_obj_id(attach_btf);
+	mutex_unlock(&prog->aux->dst_mutex);
 
 	ulen = info.nr_func_info;
 	info.nr_func_info = prog->aux->func_info_cnt;
-- 
2.48.1

