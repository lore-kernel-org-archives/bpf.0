Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026156;
	b=tlJn2iHjKQJAZpRmTq+ubCEG80Jc7BWb77knuvhFAsWkZF7E3TKfi9v1+FWI3NlNQcOj
	 e0x9AoZyMVg2WQvCaiAwSo0QGyiJXDSAmVPhp//w9xTjjo8Ips5tlFDuPET03jVpvjF+M
	 fPb8T3ZNpOKK2kbHhodmm7X1OB3cSQ2S82TYrSuEjrUsMHoge6fzjrkMRtbm4VRteFGTH
	 2e0KyP0UKxDMdS1yCczsB4ZSFuKV0Vib8LTHFS8cTJbmU8LerQWeODu6hocjsvok4FQRh
	 8+wff0nsjc4io50vDfnztozyLcdCu7Q3AdPECeebfuWmK77g9RnKi6Pnr4H1CWs2bXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVWbYPbOQsFUz/6yGZy3Qmx0WieSQltHTsG+Z5Ki89c=;
	b=J5VQtfPswQVHtnejJcxuSt/+lmcRSuD8AyKlPJRGE9A8K1MRDbePeUM+Vbi9Z4WqPvM+
	 0UmzS3WRbBcatscFovD/PprrTfBBdD19gyLFe2gH6KNywvykZIsIr708DBMjl5yWCI38W
	 nZHTcGFvoJ51z5yNBs4HBjmbKJhLgrUBoXsS/yjlCy4bqIP/o0mFjoWFgOeDyjB/xw715
	 VXX4GmlOsi2+oOT1MF0d7olq/BtKuyX6jDUQRVTvk+aXhu7dGOJxKfIc3riBR+WBRoD5/
	 aKCGeK/hmWSN63lDkNPBiHH+5RnjtBhKkd4RL5JOqlfo/OilsLGKGy/ruQj8Yua3r5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n41UT6zm;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8C8606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 11:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n41UT6zm
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so1133958a12.0
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026155; x=1798630955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVWbYPbOQsFUz/6yGZy3Qmx0WieSQltHTsG+Z5Ki89c=;
        b=n41UT6zmRks4xufqzZBsWwjcB3LBKvlCrNJ5BvuDxDijbd/7duOWFabkRtRQ8zQkxL
         m+iApv0RlhsXB4VuCKj5LCK5maVVtrLCtLALLY4og9q6QWV73Z6LpOuM2hBUsuqbIifi
         l6SP7TnO9U8Y0xZePXn7DxGNvpozgL7y8A/c9Eic9nRYp5kIMKov03zngicFXgUx7IjH
         TCTzia0dXL9FOjF5GT9eJjeAjr5b6IFOov8TKHxwjldQY30sTxLjHSCJxieh7U9Lpc6w
         JwA4pj0nCecEy7wcttl0m+jATsf/poy1lxH5XN00aQRmusx/fvtuCe5hj57E8+y3/nuw
         e2DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026155; x=1798630955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVWbYPbOQsFUz/6yGZy3Qmx0WieSQltHTsG+Z5Ki89c=;
        b=Zp1JVNLvKrop6qWC1UU+lL61jcZ7bWaK/6OmpqKyqbBorHVWrhAWOyqRunlZBgHWP+
         syibJhjcVqaCseGNmi96Eno+P5kNz+GN4srE3QB1vMo06dk9vbmRC7nEXQfWOV04Zx7g
         HsWuKUpdjEossxJDvbsCrjqDw/28x+u9r9VnXlh/7qjLmYrBKkx01giQcAlBjFdKneS5
         uK15Ufe+2qfNM+/fe2uRtSSn2D/j149BBd3ynqugvYpSaWRjwmZCsDzwCFF5M+3hQMpV
         whsf2OsEreF54TXfN0XNdPh2g3rshmhsBMe+Rclq2pPHIIqmI5/TKwvBK2LTOJsH35LC
         xd+A==
X-Gm-Message-State: AB4q+uHwGOW4c6+lqFcQunYSuRk9Cvd9feAfz9TFCLhejK/eoXur2fQ9
	EiVq4YauKerg+xQkEHEkA9THPAtza1WFwI8XVaGL31VVFq0YH8gKbocemKNN9cvi
X-Gm-Gg: AZFdTZcDA5TnnL+QLG+Nuf7jnNa369DLSUjuYmiGH5TmNKg9vxdaW/iUwnMhmPNpext
	33TzFxm+hWCNXs0pVLKKr6YtUDxcSeD/AXQTI4VXzAydDi9V34TEbG93guL3s4LvJfdt3NBlLqp
	5ZW5+abFrcEXogyMVEabkwYC9/kyWEnz+8MhwbC0SURXbeBCt0KL4zxIpdzGyCZypo0iWzg2ols
	dwu2PMGCCWv2ptKItahwQ/4/jZT7Lgo5T27+Zerm+urX3ALoBzYtasf0rid+8y4PWTkAHrK2QjN
	koBMyh7WfOGJ6s1xgHKcBBZF82fAkCM1WyBUou8xq4Y6oNEz157UNIRJvC1sRDVqAC7/1O+DRoh
	O+ibaO4WKvDyZ3Z1EDd4e4r4p7RZlbCf1WvLo4xfkcKIu1zS+02jYgVSD5TeX0/ZFpwHLhTcH4T
	DK6doSl0RYRyDHe51VYyyp+BVVRBZ9kE6U1xSKvsyJhPL5NE7WjTNPfMNAYETCecYoKpGwSq55S
	bZswYnrtliKrBSSqj9a/zRHonwGOD+J669xhut/LLmk31hy8jKW4QoKW/NEw30P3Mo+Gspxgc2s
	daaiLNJylWq79P9+SZRtxorlnncUnYox2ZzY6rawfiBBY9Cv+ANd+46vHS6rTOxwrZABvpJxg2n
	k
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr3060933a91.14.1798026154524;
        Wed, 23 Dec 2026 03:42:34 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm20172254a91.10.2026.12.23.03.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:42:34 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 1/2] libbpf: Allow clearing a program's log buffer after object load
Date: Wed, 23 Dec 2026 19:42:09 +0800
Message-ID: <20261223114210.675-2-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261223114210.675-1-denghaowen59@gmail.com>
References: <20261223114210.675-1-denghaowen59@gmail.com>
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

A caller that provides a per-program verifier log buffer can free it
after the object is loaded. However, bpf_program__set_log_buf(prog,
NULL, 0) returns -EBUSY for an automatically loaded program, leaving
bpf_program__log_buf() reporting the old pointer and size.

Allow callers to clear the buffer after loading so they can drop the
reference before freeing the memory. Keep rejecting attempts to install
a non-NULL buffer for automatically loaded programs. Manual programs
can still set a buffer before a later bpf_program__load().

The issue was reported on GitHub and reproduced by loading a program
and checking the setter's return value and the getter's output.
Codex assisted with the implementation and regression testing.

Closes: https://github.com/libbpf/libbpf/issues/750
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 tools/lib/bpf/libbpf.c | 2 +-
 tools/lib/bpf/libbpf.h | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 1efdd4bf1..e2a5b1786 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -11301,7 +11301,7 @@ int bpf_program__set_log_buf(struct bpf_program *prog, char *log_buf, size_t log
 		return libbpf_err(-EINVAL);
 	if (log_size > UINT_MAX)
 		return libbpf_err(-EINVAL);
-	if (prog->obj->state >= OBJ_LOADED &&
+	if (log_buf && prog->obj->state >= OBJ_LOADED &&
 	    prog->load_strategy != BPF_PROG_LOAD_STRATEGY_MANUAL)
 		return libbpf_err(-EBUSY);
 
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81..5876fc428 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1094,9 +1094,11 @@ LIBBPF_API const char *bpf_program__log_buf(const struct bpf_program *prog, size
  * @brief **bpf_program__set_log_buf()** sets the buffer the verifier log of
  * the BPF program is written to when it is loaded.
  *
- * Fails with -EBUSY once the enclosing bpf_object is loaded, unless the
- * program's load strategy is BPF_PROG_LOAD_STRATEGY_MANUAL, as such a program
- * can still be loaded afterwards with bpf_program__load().
+ * Passing NULL and zero clears the buffer even after the enclosing
+ * bpf_object is loaded. Setting a non-NULL buffer after loading fails
+ * with -EBUSY unless the program's load strategy is
+ * BPF_PROG_LOAD_STRATEGY_MANUAL, as such a program can still be loaded
+ * afterwards with bpf_program__load().
  *
  * @param prog BPF program to set the log buffer for
  * @param log_buf buffer for the verifier log, or NULL to use the object's
