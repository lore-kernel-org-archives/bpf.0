Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721621;
	b=mu/JgmXv14RgKDSBUBlDuNJG8hJbK5/VhA5WOVId57ibT3DYaehfn9eIDBW4z62kxL+M
	 faJszybzRvea0lj1aJsG4v51eLVGUaDyg6XwrejSK5lD3YzHPEo8ASSvfoiL4cYRl2b37
	 Jcxub2XL93oDEwgkiD5uKWTaeX6FdLUuTUVkrZPat5Q7qcx1CAXaYz5OOGuvpTAgYfvn/
	 hw4ip70LpueKfvX8FGk/iTcaiREyk2I5mkOy8+0cP6wz/c2zn8Cmj3wYEM9+G8eMz6deM
	 zJcgWC/+kFm9ax8LoY2IOdr4L6WKE4N/exsmkSkn/O2laCKxvOAo2cSpUmGMy4iwQlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8e2HTWW5rkcZ/HcQmm/QSe9CvSl4XPKWzAyo5yEIRVU=;
	b=nvg2Wm9eAjrAjsJfxBkf7drHGn3DMVsbBPqAClCMNobonJGb645xjX6VSOdbFO9ir2II
	 Fs5GAAZomri7ugh+Jt4nSadY0rrerFrcKw7VlUuF9KX/ofcb1jKBMuz8hx/Ef0znfNF+n
	 eLvk4GIOtN+KAmDzklhNFtozkUT1ENxL1jim+xoAwBLBYIMLyJ6LcQFv7/BFAdQUiI/jJ
	 JmBYn9GnzbWQOdV6mXPDPl9LiZEIkCAjZwEk5KhRxzsLeOGttRItL69sl9dV9V3nCAcSD
	 6I2ulqJHWv9Sc3Rr/CFHbdiwOmZJ91rf59IeVFPSEeNzCCkB/v3EiChCo6dlclFK8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jQmUVCH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29D3606A334
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jQmUVCH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2995713f8f.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721619; x=1797326419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8e2HTWW5rkcZ/HcQmm/QSe9CvSl4XPKWzAyo5yEIRVU=;
        b=0jQmUVCHXL17O5PLswEMhkJ6rRvnykU1zvNoZxpsWksZZ2AMGLVlW9LfzV0p/8y/Ko
         sT9ItZKEg9EXymkWnzo2Ji5P/v9uR+ujkhNW9yITjOadLeasIKcdO+jgZfMofUDUItyi
         uclqOObXNJmEIoUfkQ7RNQYyt8tSJ4zjk5PcRfO+PKoKYLwnsBtEa0rCMycGBh554taw
         UYdYlX52Un+vLDaCr9/k7w5XMV38jcFlGvdPlcylL32n/Ug4ZYn/2gPCIz0Uc1c7rJms
         vs+cFEAI2aobCZKodxzVkCUX1DPf08ZHvSbziiZdPjIq2bC8Fklu/sMPNvCierAi0YSA
         P0KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721619; x=1797326419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8e2HTWW5rkcZ/HcQmm/QSe9CvSl4XPKWzAyo5yEIRVU=;
        b=NjSZHnRBjR4M6FWDD2seh+k1FLvQ3LIsfVcwFNMpnb63soviNNQg6g95hFekXHdSuq
         yx4Lb15MCw8bN+4JZtFWUKmi4M7sVecaSpefsEXm5ESbwm2Zyxc7Lm7ETO5fUjeaf/Sw
         pcaT/vB3nDPNxiJJiAEBRsVGNZCg/I+5KPA++d3K16SNGHLMkLc6hMi4eA/ODkHY4Uye
         8xCvL0hum4zrjZKNOMU9qt+vJeJjc469fNP46aLDTF4whFbxIcdTctHKr67ATnn82BZC
         FdXMPULOKwBfGOsw/XxpDHjz7jQDclEmR46GEI0s3S2spNEd35xnhxz+QkDc9f70iIWo
         AoIg==
X-Gm-Message-State: AB4q+uFOsLHLIcj3IBc3kTkMiaws9zM4MyIU3q1RF7eUGYcbNfQahreK
	+WX3mIduYgvbPfNYuiwswh5gIyJHGeKIleLtwPWd5U4oz2B7VKXs+5GejUhNW2BX
X-Gm-Gg: AZFdTZfi0qH1MYPRPvw3l2dIQP7m7J592V3BSDhCQSo45MxjumK3LVHpvqHrNV4qFay
	nlV0KxViqos1mB7P4aT6PcMkgwHD05QSENsA8k0jMK0/HdrftsPzJwrz5xzb5e3jPk+txlNduRX
	WSszSwE6613TZnh7mxjcHqVLupoAKVt+UP9dV+TarsccoYgQZ6M+r2HXM0GZXrtNFCQfuOYpmB+
	mFbGgE7VERrIBywOLuEWZbmXaZMK4nVwwgaWxkzxRFCFwojo1+Ol5T0s/FOalqdwBhLV2eJC+bu
	dxivc3dd1echE6AqwsvH/n3LVXs9tBSfkGedYphWxPzKvpWS7sxR1u/jwaKnJwbRB4PQ3IAHh8a
	hSBGLxYX4PiDNlDIzociQv2OedfqeSUmsa7hxKUqc+5/jPnT88ASZofXzTA8Wqigbazv9DC73bk
	s6h/NMMYzcDL2DgsYIJP/OKGbV8BtDxYP/YpQoMda0MnLtt4LqH994YVB1C9JFXfxNTU67urhHR
	l/7evjJ9ulda3e57M3FYWgqrBytu64c95F8uOUM9e3IJVxG0zlhmt1eiOGoXA1zXxhVSc1iIP8f
	Rm/z4VpwHpzHe95eS5YLlPrlSzntVcj4VqBIbd1ynlbfRVPvbpLH4ApaoTbkzeuEu0Cs
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr19339205f8f.40.1796721619125;
        Tue, 08 Dec 2026 01:20:19 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28673100f8f.23.2026.12.08.01.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:18 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v4 bpf-next 1/5] bpf: Use the prototype of a module function for a vmlinux ID
Date: Tue,  8 Dec 2026 09:32:04 +0000
Message-ID: <20261208093209.291091-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208093209.291091-1-a.s.protopopov@gmail.com>
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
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

A program can be loaded with the BTF of a module and the ID of a
vmlinux function. It then attaches to the function of the same name
in the module, but with the prototype of the vmlinux one. When the
two prototypes differ the program reads the arguments as wrong
types. And if the module function takes more arguments the
trampoline doesn't save them, so the BPF programs can clobber them.
libbpf passes such an ID for "mod:func" when vmlinux has a function
of that name.

Take the FUNC of the module instead when the module has one of that
name. Otherwise the dedup of BTF merged the module function into the
vmlinux FUNC of the same prototype and the vmlinux ID is right.
Loaders which pass the vmlinux ID keep working and get the prototype
of the module function.

Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to modules")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 include/linux/btf.h  |  1 +
 kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++--------
 kernel/bpf/syscall.c |  1 +
 3 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/include/linux/btf.h b/include/linux/btf.h
index 6014282feacb..06f6c6b78782 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -254,6 +254,7 @@ int btf_check_and_fixup_fields(const struct btf *btf, struct btf_record *rec);
 bool btf_type_is_void(const struct btf_type *t);
 bool btf_type_is_arena_ptr(const struct btf *btf, const struct btf_type *t);
 s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind);
+u32 btf_remap_func_id(const struct btf *btf, u32 id);
 s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p);
 struct btf *btf_get_module_btf(const struct module *module);
 __u32 btf_relocate_id(const struct btf *btf, __u32 id);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1b5594..0d6258036733 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -664,19 +664,13 @@ static s32 btf_find_by_name_kind_bsearch(const struct btf *btf, const char *name
 	return btf_nr_types(btf);
 }
 
-s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
+/* Look up only the types of btf, not of its base */
+static s32 btf_find_by_name_kind_own(const struct btf *btf, const char *name, u8 kind)
 {
-	const struct btf *base_btf = btf_base_btf(btf);
 	const struct btf_type *t;
 	const char *tname;
 	s32 id, total;
 
-	if (base_btf) {
-		id = btf_find_by_name_kind(base_btf, name, kind);
-		if (id > 0)
-			return id;
-	}
-
 	total = btf_nr_types(btf);
 	if (btf->named_start_id > 0 && name[0]) {
 		id = btf_find_by_name_kind_bsearch(btf, name);
@@ -707,6 +701,42 @@ s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
 	return -ENOENT;
 }
 
+s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
+{
+	const struct btf *base_btf = btf_base_btf(btf);
+	s32 id;
+
+	if (base_btf) {
+		id = btf_find_by_name_kind(base_btf, name, kind);
+		if (id > 0)
+			return id;
+	}
+
+	return btf_find_by_name_kind_own(btf, name, kind);
+}
+
+/*
+ * The address of an attach target is looked up by name in the module. Take
+ * the FUNC of the module when it has one of that name. Otherwise the dedup
+ * merged it into the FUNC of vmlinux.
+ */
+u32 btf_remap_func_id(const struct btf *btf, u32 id)
+{
+	const struct btf_type *t;
+	s32 own_id;
+
+	if (id >= btf->start_id)
+		return id;
+
+	t = btf_type_by_id(btf, id);
+	if (!btf_type_is_func(t))
+		return id;
+
+	own_id = btf_find_by_name_kind_own(btf, btf_name_by_offset(btf, t->name_off),
+					   BTF_KIND_FUNC);
+	return own_id > 0 ? own_id : id;
+}
+
 s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p)
 {
 	struct btf *btf;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5..79e2d2d4436c 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3069,6 +3069,7 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
 					goto put_token;
 				}
 			}
+			attach_btf_id = btf_remap_func_id(attach_btf, attach_btf_id);
 		} else if (dst_prog->aux->is_entry &&
 			   dst_prog->aux->func_info[0].type_id != attr->attach_btf_id) {
 			/* what an entry calls is a function of its owner */
-- 
2.43.0

