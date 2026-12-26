Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298302;
	b=ApjjF2/sxjqPVBIwqXzvBfXtSV50okyzmd6LYiPJ7/nx7fFqdh5/AxuCjQsjQ+H2PNlC
	 SJyesWgtgstGwKPlecBgl35AJtjr//mapPQZ4ZXoxIH2vmtYFfRx81xFGZxo2y/HlwFin
	 ONpiglYH6YH2voGvUNYoCbky/dGAN0cn1q7urb1eIlKxZ6iwQnRe1APD7B+RauppOpIT9
	 XNi+9dip60HJwET6jkRhA6XfLq+jWhSTdGSDPbiuiHED+oWcpTwjgLjvRlAUlF0CSyO4c
	 H3BPamOnhjWJymI4sapc3DecTBZXlU5OujMTX+yUT3OPOF8GV19CR7krN6mvM47q+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
	b=guN5KFAcemOAWMlNHPLcOklIvgEdK8KXHIuyvfJZ2oi29LQ1sdXFXPDtmGoQOrIppii2
	 uT/Ag3V7YUAt5lqlQVOj+ZMkIBrJMavsIWEi4MD/X3ctPlBys3/9rnlv8L79ipMAhjTFz
	 uAb31PZS+8cO50y4ZG8tyhd+jOHP7gMGjlWIzd3nir6jHlq7u+OT2WinjLMFWGaS0YMGV
	 uyNuww6W5S5SXfTDxdAPj66T70xOn4vDSANoR7R04X0AIoFOOmyKEawcmDSVE02syJQq/
	 TwBaJWZ2S9c1vW+qO9V0Q1OloSl/aMaG7aHIbVjjnN7Wrt9HUQKlUUg3F6PCVGbtvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03UIDzvw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C39B606A321
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C39B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03UIDzvw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso35359395e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 07:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298300; x=1798903100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
        b=03UIDzvwp4yV2S80x4Y6KzlL3a7fJklvKbe5ySbGnNriZlrHBNi2P8HQqFGzK5swjk
         BqPfQJPPykHD2mpkIZkVNaFyX3g8LH4hwwijkmdbeDynigS/AUTWWJNQ6/FQf756Zb2G
         KdxfYxyiWnCqP085P/zSSoEBa7nGkFs2A/kTfUoT2JidV5Q6KTqHDdQNu4ZtT6kU9Wha
         wH9pRt9dgfB/cTiejhwfpADrxOhfJN4kVs4OjiuVOrGdgtDVEII9TGiNBvMBIC3B4Vk9
         0pvsOs4H7LuFTBKa3/7lcyIuiY9SeDsmGuLUEiRlm7JNUpTxr5J/IbSDMTWttUxxXSer
         TM6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298300; x=1798903100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
        b=Jp+0XgRtdzBVTnLkZ195lVoNu0syluIzLYXgaNt0YT4srVZvr37Tir5MaiDjZUwXhE
         rR2Zqs4EkjpCWVmTnskznXgKScN0bco3GXkro2rflKbAvxp4WV0YAwK0OdLLNO1isTCu
         LRX9DIwsUjJxlpRXXTkbdwDXrg9lf+VXEmNfNN96t0RCaJL4umFMj0bHjn/9WJk8cqRC
         dOg1UJFyndji6IDbfkA3TQDv+5pjRVZRC75Mms/1ovCmyo2UDqpBw/b7ynhZ1zqvo95k
         0gVW12l2iKDxSEkDE+Icu54mIAHQtqX//eTJYktejB1vRV4sKH8U8IuVgcRXwObOaw8j
         Wirg==
X-Forwarded-Encrypted: i=1; AL+hErHrixolrr4cvsWtXRcullxWWFhql4MJX+0r1N2M7ID3wSv0K84rq9vZGPm17GKXdFao2kM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNsAcCQot1VHvssvNjA/q/wtFj8Dnpy1hcCsOb5pRZqi2JUCSb
	2XDrDzmb30Y8SWEPNg1eLjSEFzf8qpDSo+l7mA+Cfjz0874RAMNzXTbF
X-Gm-Gg: AZFdTZdjbUDqvrq2SaeJ1xzGXxTlpe19XQlYSl1v2/GlWQTxUmCLcDVufzrDuRHXZuJ
	bZCzJJr1XCy1WfHuSNq8Amd55sX7Q4Behl4IBqwE78DxcTJHY47JEk4E+Mdu3d0hEzBHlDavKHT
	4v5uRrCx4QCFjk43qXqg9YmarRJCar/AF8erOhSNzPvBHJBA5QhOOQ9+jlIZGYsB7cyTqemvJfp
	Sj1gsumObtjU2Eg2zroiLhmM77P4lRgEG5wwu3/Cz1qr1xRYXeDzP7qK/JeViANg+JpkIYPNLi8
	49kSsEHJne9zBdxE+TtMDkeoQJrSM/+Au46kqKKiY6OD98t8f+nHphyzb3r7Jh8wFDuaDuWzz/M
	l3jL6iD/YT/mCFzXbsaMgK+aAszBBaEcyP7p7NztYLXZRuo46WZy1RpsZQeNK3uGaLOM2QRQdgT
	pwNLyRmuvseowbiCw2+yWZTsRxvCfnKL6DSpfl8jey1ibhiBpFU6KCsgBu3JJSc/3zMq7agxgxD
	tUz58u/ekiGE53MAElJGzL08XddBNkA3BrTm0MzjG/tQDY/6wLq4pzIbMz7MmQ1W2Rhqe3L9IeD
	vwLlsAIOELqmVVPp3SAsaOhxSvMzDXw+4jaFZ9nhfC9AWd7tvETMzxfzVv30Fnx0ajQU9dz13YR
	iid5zMRZqgPOxKwh843AzYsn1XAsXQE1QQcXzP2khxvX5h111wXTDuvLRfA==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr256794565e9.13.1798298300643;
        Sat, 26 Dec 2026 07:18:20 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:20 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Qiliang Yuan <odys.yuan@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:00 +0000
Message-ID: <20261226151801.371978-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226151801.371978-1-aaron.ilift@gmail.com>
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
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

From: Aaron Lloyd <aaron@iterationlab.io>

If a dmabuf iterator program returns 1 to retry the first buffer, or its
output for that buffer overflows the seq_file buffer, read() fails and user
space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
ignores p->dmabuf and takes a new reference.

If a later read() stops before the end, the saved reference is overwritten
and the buffer is never freed. Otherwise the read() after the end resumes
from p->dmabuf and outputs all buffers again.

Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does.
If the list is empty, later reads now stay at the end too.

Loading the program needs CAP_BPF and CAP_PERFMON.

Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Please queue this for stable.

Tested on x86-64 in QEMU. With four buffers and 8-byte reads, each failed
read() of the first buffer left one more reference to that buffer. With the
fix, none are left, also with KASAN and lockdep. With the BPF CI config,
test_progs, test_maps, test_sockmap and test_verifier show no new failures.

Kang Chen's series for the open-coded dmabuf iterator [1] fixes a different
bug.

[1] https://lore.kernel.org/bpf/20261113035640.948458-1-k.chen@smail.nju.edu.cn/

 kernel/bpf/dmabuf_iter.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/dmabuf_iter.c b/kernel/bpf/dmabuf_iter.c
index cd500248abd9..d3c1733e0530 100644
--- a/kernel/bpf/dmabuf_iter.c
+++ b/kernel/bpf/dmabuf_iter.c
@@ -34,6 +34,7 @@ static void *dmabuf_iter_seq_start(struct seq_file *seq, loff_t *pos)
 		return dmabuf;
 	}
 
+	++*pos;
 	return dma_buf_iter_begin();
 }
 
-- 
2.53.0

