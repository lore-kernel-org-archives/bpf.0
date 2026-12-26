Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312766;
	b=HAfuq7AQTKsHUyIkvCHYZMjFR5pwxFNrUkmFhMbeRRjcPshBjJgkRQ2JADO7LCxs601C
	 lgmt0OwIGh8Br3Liqmi0yo3pxUkZ6iKtAV2vkG7/E+d259oSM1c3FKbvE1nB4z8CR4tUH
	 9Ujx9z7NfDYTN5FxA/1CNmGOPnUj3MM/EaISpSRQrPLF4+TeylS2fh60ymU2qFhgwKylO
	 902dWPJuoKGdDS0jDzgz6153BTzvmpPn0n1QbVfRXxWCNE3iu0SNOuyLDnHBYnQbZ3Miv
	 7knNAHZmXy8YsaEic0HgfzDLtiWRcbH2ijITDIsHESr3QQ+sI2YA/XVnet9FDFARnnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
	b=PUfDfLiSwFIszN8FGqBTeEM6Vn/fqb4ZuQ4KO5xIFurWVhtKozvQns35YbFxk34DUdMH
	 mvJLAE8Ilw7EQrgXRJp0RUT0PkBhglSy7GnUhQWgG3Fw972hRCvIgE2qainiWzCKKghG7
	 l2Lyq2GBAaaY7dNBkW81lxrT8FSVRYZRGgijPIX930Yuxz0CytoSeOBhmOa+4T61AOGY2
	 F6QTIOezWfdpSbce7yHDEnoRIsywoHODwTKX0h8w8TP30ZUfeEeC3n4Kd7Vdi41BFQfQn
	 4llc9auzb1WL5MyLoX7elymR8tSltjj/vKebp6RIk2x1mQnqAyC/U+I5qFmJUpf9k2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhchhKlO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BF8606A320
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 19:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhchhKlO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2276335f8f.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 11:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312765; x=1798917565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
        b=MhchhKlOj8sh+oPTipY9wvg5yjoNAlLgn/IbNSsafpywTm6C5yd/Wde1qrWiAhmbVp
         hUi91M8pAQdcWcX8elqpoUJAm9v/wEe9Rdq17vfH/aHeBXFWpI8/YnJeHxVsMpkTZo/B
         uE0xfQNvzeX/HYRm34Yn8i5ejPy9nf1GwMbUWhwIqGCORxNyjOjnl1eVK6YunMbSgrUe
         atnA4Vw3F03CKl6WlS2C5H8jVVv916Ka88uYkNRw5u7eCsg+4+++OhRDc17cw168C+Kh
         i/MfjXQ4yWtWJ+ZjcWiCWmEnyOWIgTN94C+EuKsVv4BOQ5sqPr3iaCKS0MgyLgjGZhPJ
         zEpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312765; x=1798917565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
        b=dtnopWjbi8qIri2EoGAMurvLWtlqyRcuOX3vxQG61x/iePukDdR/t+ctJ1KMoSqBqX
         ATWNFk4wSX23q2245gXnLRqSOj83N4ubAczzQ0L8Sl2/lh3lFTYbHOIKpSdSBhnaSovs
         QLih7JV9U2Pue63MOaJ8DAC4Ez41kPc0pcOfxXQlg5ei6xTSdOdwdY/5xOUgtznLzLft
         ruTSluN0j9nRuxjhpr8spM0EQzWAjFlIt1UCnbcTb+L98UWyjDaLPZjMlvlUgCiy7rx6
         H8vDU40MNR7KI9658zZnEEQe8USu4++f75sDdPE9pmJo9c/h5SKltOyoO8R1zAGWNrJo
         nMbA==
X-Forwarded-Encrypted: i=1; AL+hErEnb1WKrhsVg5DmWCSnPzbJp4azbjdYBGAPJJBFmCgiocSF+BDUY2EEg9Mc+xMXgg/JNDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyd8wA4AwNT9DSdsbitlFdDGw1DFMaH0lihF25/n1eN55GQlF0
	pGYY8SQj2hhuzN/hdsyZ/qTNhvcex5AYXyKqSKjAIxb0ybSXu7AigxYj
X-Gm-Gg: AZFdTZc3TfBPZwf+FGiC6NC50DetL4cq+DoSO6UkGB6B3eUYj08McCJIrpbsdVByOTr
	/0gSdlsgNNohzRTpw1lhF0JZo9y77XIIV9wV/VL9kBQ07dO2aaK0fwkyvwcyskNlBscwDGwJYyC
	YJGrD7yIcNnZ5W3+95Tsz+RZ+KzgtC7cbTRJ/FXKPwgMsTbwhhtjXJGfXoiWXlL5746HQxHZkSk
	i2ggzjT9Pmo83XGwws4TJI+EFE/23kDYuNuAxzSGtnkCU685wdURODCzXDjmiErPw7w+8HQxy3Q
	ot5H8Xk7HHo/gQ7Mx8T51ZI1yBawF3pqxXwKvqYabjQ/TDiojz7BsCqegezIN6LYDw8lGKEPHV+
	uWBv4Bkybr2yh8SCBxvalgO+4zrBCsz8H6LOxpnvRtx1J/YxQN/AnK8OUp9Lc8YbXZ8Nxh1Afgr
	ehaBDQiTPx2jTyEoO1PP+rNIQViO07tzyggHBlWtpIpOfjBQKIPB4ykPh94CHtsSkOIu8+o9SLh
	S68HT5koGYtMs+1q4mXUv3JTc4gavjI48WojLFe4bFB+BiEvOzGJMLSY8Ka9czw+4L/0u9trKZm
	tppdCttAc1Lpv2awxuAba67NP0Hg1PrslZwVYecYL5th6qKKeiOzl+rByt16JFIq1RjXMA2b3vO
	lh4nhw7oGaE80qTuHVMWWeBdua7o0WyXZJSU=
X-Received: by 2002:a05:6000:1868:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4effe8b8ab0mr25955580f8f.35.1798312764647;
        Sat, 26 Dec 2026 11:19:24 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:24 -0800 (PST)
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
Subject: [PATCH bpf v2 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:05 +0000
Message-ID: <20261226191906.37326-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226191906.37326-1-aaron.ilift@gmail.com>
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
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
Reviewed-by: T.J. Mercier <tjmercier@google.com>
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

