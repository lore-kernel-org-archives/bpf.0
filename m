Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527258;
	b=JSkLvvBViODXy0KgTD9a6ov4qYZHFcXk+e5AfZ6IAiUdrE1lAyVS3dZvZ/gLX4b5CvR5
	 2BA3XVUOAspZ6Yh7zNRa2m+2b0GTxvQyMF6a2PsqrgbAjB8QOGzgIJiVpp4Z7U/kVAMlC
	 fIQDVjUgEsd5ASRxFcQu+hCk5j9p7DJpwQLsttuOK8dD9ETmeMEcq57JdzyEJ1SCf4tnU
	 r43+68PCarl2271+JYhYr6Ca0oib2T/MMfJzgQpyMS+rnF8s3/u2wI+7dPzOG/vW4EoPu
	 8SGv9erFgkG2AszkM3P5YWKAvdJYnWexqmWBNF2zPkiI0sEJZPLvdNBB6AESl4b8dWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=X8Gghl62VR/YWDlbNb566zUDz8pHSJ+51e6w3rP+isg=;
	b=yepWgBTkBOCNvRc91y0OF2OUvKOZSYMs2BERe2o9iXku4ahyNu8818NWPyX1mUXlFct+
	 HFKaIxfnjyqKTdtQKdmxiZ8UQPOWjKGtPGCM/PomGJonAYkAGYL5WO3Cd3YUaI37FfKxr
	 nClutmkxtMxAMJ3bLKlQxmn74VA7vu6FwdjOUQfnsPmCa9BQRzzakqH7hlGHaj2n54LCm
	 2bfvc5ipCHd7LBFIZzij6R6wgT9tyYtgajP14yWuA8ZWFKPNp1bv4ek9Wql6gSYFq/ERb
	 mOFAFenGqxnghc+Uh8RC096YneEBxLGKWU8fIFVtsTLF+t3rGDX3NXtxtuy9RLt5FCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtTCoFyf;
	arc=none smtp.remote-ip=74.125.230.192
Received: from mail-qk2-f0.google.com (mail-qk2-f0.google.com [74.125.230.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F015606A69C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F015606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtTCoFyf
Received: by mail-qk2-f0.google.com with SMTP id d75a77b69052e-55ddc0a2ddcso7788641cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527257; x=1798132057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8Gghl62VR/YWDlbNb566zUDz8pHSJ+51e6w3rP+isg=;
        b=LtTCoFyfhhEaX5OYZb8ym23nnpPcoeWE5b/bL5QOE+1A3j3YLge1Nm7UbBFVbxbSdk
         Jj2ctXnwzKj5tUR3WIMxgqnts3G76iJROeE8ak/GLRj8vVZZXRCdPidT7+/e0reQlhy0
         zn3E7vbmV7+yzmFVyMmvw8/kn98fpDGVMAeW8Dxhy/HJwKd5zH3A5iAQmcnWV0e7lMDP
         9jJ74wOW90PsuMDAXHqO++lXd1FSxw8LX4kkAhYIkGFRvIE2nMUK3QjJtfZiJX6KJ5y+
         VtTPi9+ei4oJYv7HVC+a3oTcNlFlJ85A8icKmUdBJc9BOCQYgijSBRox2pH/tkai+AE7
         knmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527257; x=1798132057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8Gghl62VR/YWDlbNb566zUDz8pHSJ+51e6w3rP+isg=;
        b=1SNEY8U/RDDV6WTb1yPunVN2UBqqvW3KjQzCG+1O0pdor2EOSBd/8lVpSoGk1GK8fm
         cKUFey8RviG28SE3hM4VyzHidY4Puok/zIpoFdtTgJxSgIk8/MeF3qXmkdG7vf6XRufC
         YNV9hW4mJzhkS2geWr+fGXy7dSkqRaJzERq/4NeNS2tvDo6DvGalVE9fbI7BgtdBrNvR
         vI/TTOtpIsKb9mB5DYT9bvwT8aeWtOVSIuSU9dCYEOS+4MDPdzv+BLMDetS5WW82k2PQ
         VPMJy2SHq2kaLbaooPo1eOjv/faqn1ALjAq4mwjx9KwPdcD8ErMIR7fbI8WUe4bXLnPd
         mo1A==
X-Gm-Message-State: AB4q+uEQxEZqiM05cr6IKE05QuL2FseeTkhDR7izouR4G9shx2lx2OIW
	qzidl+RpfB6EH07NYSO1Zk/xU3QbVCEJsh5SzRtY0JTvdsKsSkv8tDNtkuZDOZxCJCc=
X-Gm-Gg: AZFdTZfSN1fnRPw6vE8a0OuG4eavNQWtyPwdrLyNXVbvBrevYIe3EBc8B0H+VS+yCNj
	8Gkmw/I5aPWETKtS3tUYXo+eNZ+rUdWOU+IIW1McsYO74qzW0ABkrY8hUkwkRX2KyGoG1wQB6zH
	PAC1f8Pp8XzQ/vF0vh0V8hotN3PhtQflMg+pgC+L40hRkCuYU5Ku5fW1HeMOn0EgCGRwh9zyzYk
	N5VQk47sQdi1yw1RFk/jAFYjEzAM4l0KoKmyOrbbPY8Tf926VBGoRbDXKMf98isMV6vyGMVoyXd
	P0d1wdk6IdTb25nSN6nhEYfjdNTXUybsJsB9fFh/7+NKA++aEzeLn3RqESjwy5xxdArTVdhHMqz
	j8BWxk0a3eaNrzM3wgsLhC4CYQbpB6gsZSAWcUiAbYtsgI6nQwr4hrWMfobNDs2LhpNs6cpjTeL
	myl++gdHIh4sV0HD+cGl1nBXss6G8rHvLFRFFzbTSu4X+NNaYyUKn7q+MWn9AfsY9rr1m+H3uR2
	dMbB6dccOQm18afEsdgzCBGXybi9mlUZdr4wgwe+h9b3yNCSgWTSY7/sgcuY0b+gLGke36i+i2E
	l0Yu8J4MTwErhq32JxJsmMCEzfhOJJ/mw7qAl8cwNaMyTNGheJX/I5QzIuEDF7Mz+XH/T4RYzTp
	dA68LOiz6SV93NXLUjBQ4A7UxTgW0HHRM4Fx7g82dozcx3U5ttFwP+ovSeQ==
X-Received: by 2002:a05:622a:4c8b:b0:560:49a:3f82 with SMTP id d75a77b69052e-560508e2028mr35536071cf.8.1797527257297;
        Thu, 17 Dec 2026 09:07:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm49162471cf.10.2026.12.17.09.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:36 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 32/36] bpf: Add bpf_obj_free_internal_structs() for an object and its record
Date: Thu, 17 Dec 2026 18:06:34 +0100
Message-ID: <d6514cf06e18843301ed6f44a9fab62040cc8f41.1797527076.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2266; h=from:subject:message-id; bh=dAi5oUpkIA/gIKcBy5sPbC6Hfkm0HtpstUe5OQoA+hc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTGPa1AQ/tZUHP9WqzC39e6hZYBIX9zfpZ4tb5fqv/PI9 K2PcUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIlMvMHwP9PYXVzhwc/ZawWnsH5n4W Ga6LK2j6e1u9uh61HPOSvTyYwMX3O4I0X1d6Zbff44hyln1kqlvfxpxQGnJ3y6s8/eZrYKAwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

bpf_map_free_internal_structs() cancels and frees the timer, workqueue
and task work of a map value, using the map's btf_record. An object in a
typed arena has a record of its own, that of its struct. Move the work
into bpf_obj_free_internal_structs(), which takes the record, as
bpf_obj_free_fields() does, and keep bpf_map_free_internal_structs() as a
wrapper that passes the map's record. No functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h  |  1 +
 kernel/bpf/helpers.c | 17 +++++++++++------
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index a82ffd28c4c6..ca4750421a25 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -806,6 +806,7 @@ static inline bool bpf_map_has_internal_structs(struct bpf_map *map)
 	return btf_record_has_field(map->record, BPF_TIMER | BPF_WORKQUEUE | BPF_TASK_WORK);
 }
 
+void bpf_obj_free_internal_structs(const struct btf_record *rec, void *obj);
 void bpf_map_free_internal_structs(struct bpf_map *map, void *obj);
 
 int bpf_dynptr_from_file_sleepable(struct file *file, u32 flags,
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index af452e829493..ff2c9ed37b4c 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -5532,12 +5532,17 @@ void *__bpf_dynptr_data_rw(const struct bpf_dynptr_kern *ptr, u64 len)
 	return (void *)__bpf_dynptr_data(ptr, len);
 }
 
+void bpf_obj_free_internal_structs(const struct btf_record *rec, void *obj)
+{
+	if (btf_record_has_field(rec, BPF_TIMER))
+		bpf_obj_free_timer(rec, obj);
+	if (btf_record_has_field(rec, BPF_WORKQUEUE))
+		bpf_obj_free_workqueue(rec, obj);
+	if (btf_record_has_field(rec, BPF_TASK_WORK))
+		bpf_obj_free_task_work(rec, obj);
+}
+
 void bpf_map_free_internal_structs(struct bpf_map *map, void *val)
 {
-	if (btf_record_has_field(map->record, BPF_TIMER))
-		bpf_obj_free_timer(map->record, val);
-	if (btf_record_has_field(map->record, BPF_WORKQUEUE))
-		bpf_obj_free_workqueue(map->record, val);
-	if (btf_record_has_field(map->record, BPF_TASK_WORK))
-		bpf_obj_free_task_work(map->record, val);
+	bpf_obj_free_internal_structs(map->record, val);
 }
-- 
2.53.1-Meta

