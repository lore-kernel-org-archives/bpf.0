Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880034;
	b=qSQJJ3rEBBMG/VHyDGAuGFl0zJIpmttNkmEmi5qsvWOLH//bUr24zFmJOARIxV1SUf2e
	 dWCyqPcwSuTP0DWNoGtYyV8piGlyggIdJAORFX7uzaw4KuxmBo+mVPXG0tLLqhenA46/+
	 4tjY5mF3f3uTtjWZQh0g2XwhFGJkSy/9hhxolIkJ7qzopVdjuOST9GJ4KeFxY37NPY1/d
	 8SIvf2zNfnLxgPX7QoeZamZCfACkWEhEKnMkWeCPKpdcSLCzmhkN45jTErIOOnpMbKPmW
	 Yhdo+kYiuhl+ypPf0uEhAjzkHudLDMoyBtiQfNLfxobawlXdi1Vcy/wwNzHHFWQxNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=dLA7zoPtXfcBEiCFPtpsjQ43lccsqOovko+xaBnN2Qk=;
	b=f0dcr4RGgioZQ2ccBnaWmR4b/8GzGkIv+fbpL8X3shrYtd5w0KJBEnqKO3OyBQQU5MA0
	 JP80SI7tLs7XMb5i7rKoYqqUXZRiJvtcjWO6xRzSlOEdNdHdiebAoXWthaTEa/zGIt8hd
	 xA99BBKeA01f2NFZpo5QJAgha6RCinV6wzlj71aaEAv6yl16h2BH5ZyFNnRdld7ATJ305
	 dZR8/asS/KvrhZ/v11O4t2HeRFQ6PWrRMkAx9+AZT5qG2fb0AeLCP8xfc4+fmoo2A137N
	 5SB8Mwr2DeAACaiy+KG4yEyyLb4s82LHqSj6RrTtOZ1p/bDREuHQ0kzUgKFm97BG2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nt/H3OPQ";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1DE606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nt/H3OPQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1163063f8f.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880032; x=1797484832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dLA7zoPtXfcBEiCFPtpsjQ43lccsqOovko+xaBnN2Qk=;
        b=Nt/H3OPQ0c66ySiXdyJ1gXs55quOap12QyTPeA225XC/7wIAbNFsrC1kXTk/qleXGa
         TYka7s5Q7w6bf0m45emJ6fID2RIrrM9a3QacfInEk1BAMCS6jnyIaAAW1zGcF+7S5lle
         cB6f+DKHX8A1suJjs1Nkddgds7I5o137ox8oM4bVygpIdfcfSBv8z9hUB6gwIgOkZEo9
         XQmVq0fJGxb31DxUj27eezWA/2NVl5ntPSIQ1TPsCt/YPoptJQe/ktmi0h037lFTH/Qh
         f4r8oqega10Cp7Wmf7wBSsV4Ffo5drcwILw1vvmaUSriZDeREo9ZlrwPlg2Svtt2CbcE
         EJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880032; x=1797484832;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLA7zoPtXfcBEiCFPtpsjQ43lccsqOovko+xaBnN2Qk=;
        b=S/44krWkCmPmjzYXtcqOIORdJwnedlXvBZpjDZwuwsq6+zmVWIpOhRQaEo6m5N9e+V
         v/BTpTUK2RAZAfon9wUoGAvFXsg4wIZ8PZEH7U6kE3bJtypl6iLhgwjwgQupQqIvMsig
         zIFf3kyliUKhrYMmZBBa/I0v8VKHSnKUGbfHUCTGGwI3MY3ldC/m/MqfUJTjVrmVH/QL
         5yP5c4CxItikSv/J/ujq6oB2ELgF4/swaJUPhwExbOk45wYBUhCRbszztDyDbk008qWL
         RYkVpznOsitvT5mi/dDaIaMvXBUIFP+uI866mKULngx+9XqrKU5d0ZzYlsVJF1sORtem
         kOkg==
X-Gm-Message-State: AB4q+uHn2NjmIYNAL7QHXSGca7fYczKEgTisszsZ7Cn9RT0x5TH+gQ7K
	H6yiOGlFrI0bh+g9Ql8P2d77UFhY9bfdjOLGBXUBkjbPv5fBDkq+xkXyIDty4FkD1Dx3h5xd
X-Gm-Gg: AZFdTZe8n14sQ65A2HuX7/9NDy5IGiFPWFZF7dKK3MdvfYJ7q8bXAASuptf2UR+Y2Uh
	XdaheJ9EHA02224Tdnk8xy8NfOUKIxEs9yYFcKwQNVRueGETc5hyYTRrH883cZrgDFW0ax2GI5+
	Y72IkrKLvB5iEU9M74GNbj/EGHh8oMCXp1WEgXIW+8d6+KhtZXw2qAuGs2fWfWK6vgmaDqpoz66
	nQ9R0OzmmsPZriek6Bf8vhCPb6Cp6D9djxn1yLd4dcV6aSGj7PmxR+sHcFwQkxMTCrJRxC3m8Mf
	mKBbIgR+wlMcR5FtrsvnIkR02hwS0C+h2OYL8pX/hUH7S4luZk6CClmEuC9xTJrU2wjgTOJhBeX
	gYJ0Cr/j22sT7+xNadAlZjTDLUbeuHaXd43YsbFpiq+o3Q+RgLtsFghQeDgJEY+lbLmIboqvdMR
	8oJYxAJK1YNuSVFTWdFnPAbHaEtPZB1hPCMQuvEIXnkAuC1EwFHSAwN2CYYfoNwKTfNFQn60kzu
	zZn8ha92loln7S0f/czHlU7lceyFH5o2NuCvWso6p9IFWMpje8OcoPL/FuDVntZZg5H7k1sEDKl
	7RfBZkDQyTfBsDZSKrhtgbtilxCgxxL6ySd68kJ7x14ToZ4G3AQUXHRCgvXtnVzW/SBY
X-Received: by 2002:adf:f146:0:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4e049d9f33bmr7188849f8f.31.1796880032168;
        Wed, 09 Dec 2026 21:20:32 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:31 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/4] libbpf: Don't divide by a zero alignment in btf_dump
Date: Thu, 10 Dec 2026 08:20:13 +0300
Message-ID: <20261210052021.119122-3-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btf_dump_emit_bit_padding() rounds the current offset up to the
alignment of the next member. The alignment comes from btf__align_of(),
which returns 0 on error: for an INT, ENUM or FLOAT of size 0, for a
struct that contains one, and for a kind it does not support. With such
a member after a gap, roundup(cur_off, next_align * 8) divides by zero,
and "bpftool btf dump file X format c" dies with SIGFPE.

Treat an alignment of 0 (or less) as 1, so the padding is still
emitted and the dump finishes.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Fixes: ea2ce1ba99aa ("libbpf: Fix BTF-to-C converter's padding logic")
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/btf_dump.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/lib/bpf/btf_dump.c b/tools/lib/bpf/btf_dump.c
index 3387ceb2a..e7fa111a0 100644
--- a/tools/lib/bpf/btf_dump.c
+++ b/tools/lib/bpf/btf_dump.c
@@ -931,6 +931,10 @@ static void btf_dump_emit_bit_padding(const struct btf_dump *d,
 	if (cur_off >= next_off)
 		return; /* no gap */
 
+	/* invalid BTF, e.g. an INT of size 0, gives no usable alignment */
+	if (next_align <= 0)
+		next_align = 1;
+
 	/* For filling out padding we want to take advantage of
 	 * natural alignment rules to minimize unnecessary explicit
 	 * padding. First, we find the largest type (among long, int,
-- 
2.43.0

