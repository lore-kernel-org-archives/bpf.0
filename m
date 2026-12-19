Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662782;
	b=2Fe6Qy4RER6c6EAvpLmH+1KuDF26aBQNS27jZ43U0RGFh6jbz+4I2wmmvAFDr9L8U8c7
	 i7mteVsYv/JqIYq/4CmZhwOpWIAEyBvpEaRmGbcpbBP1EK7s4GoRszoY2oVeOv5IgtlxG
	 Y9th+IarMtgtHBPiPjCSKjGMsZ3LMQ5ioZbOLMala7ChnioJMOcX72Bf8GYS+kM6XMZSy
	 pcQJIehvA/+FCDwwtgcMaxaCi5pfR/ItDyok6ZLEcA8VRrLMsMt0fjThCTyit/QczDjai
	 aQH4NASfz0bZUpK9k8g6RgKXwEIf7ygwAKr6G/lEQ411lZs1NeBOYk5Jayj5lO0Xrfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=wr6T3HhyGNCiFZCmeQZbASws2ZL856haJuuEAp3b/Us=;
	b=KeKYSBc/f37oCDBd+q0OvUAtikcm8CoI4N46Cxy3WJQS/xkKPkkkBRD3DKz1TEASNb1v
	 G5rAYZg450O51zNBNJKzz0Z5y2Bzu9hWfv8Cxgmhm7jt9zJwIReSrJUsNDfy8672APCrx
	 ScXmCddTGXGfpHrWRw+1LTbrj96PwMnkZVj8lnKO6GlCe8gQzGjYu+ENq6NF5SGJR/dbi
	 /KBKXDrDz3/FrmRpv6qYQFrEgs98B0uN8t/u8GmpLbxs0yQz35yaHpoqKj+0ZOlS6ZU2V
	 2CvuKfs60sooHf52Vv7Br//XZIZl+ujL4jpc7EnhU7x2/WDu+Qvp3y5AUQK7EMkfhtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ES3WUKkF;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E0D606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 06:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E0D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ES3WUKkF
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-74ab99038afso1825432137.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662780; x=1798267580; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wr6T3HhyGNCiFZCmeQZbASws2ZL856haJuuEAp3b/Us=;
        b=ES3WUKkFjCnfQYtcCsdvgwQQaMNbQg2MOTgi7vPKUbrErFQ/hmiOf0wZ7lFrPQIKmB
         M7NZksy1IJIzt4IT1yDEH84+R9Glnnsmbw9x/xpwjP19CGe5RqmNsJv6nZnclUo6hOX1
         ndB/LCV74tUQ2v5f5S92OZGT8nPEUwrE6iTrctlO7+ZBUzVRxzs+KuRb+UX00yFaUMvY
         LtnxZpOiLF8Bwg1dehMfP9DMPXQlm0xcW6m8yu3ZUUytb1LNp3pd7/28SeZvIjRZNVLv
         qBs7U+9E9/hIHQ5eSh4zsAYqcz4jI5se0dqYY2hk3SeITK9XrPPbOz+FAd5loetXlLIQ
         6vPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662780; x=1798267580;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr6T3HhyGNCiFZCmeQZbASws2ZL856haJuuEAp3b/Us=;
        b=OuXpeOFwPptqTsv93V/zDiWpzM1h3oCYOqFmJ/EnaJP7CjUhZemt2PyIoVtUwyGFsB
         V5I4vQQ2246tu203dEkxx855kHvwpwMuAPpBzfyu+JpcLnnvCcfTgxCMSRWlcx/wpfyR
         cQA1de9Ng/WkOO1Krn7z3+cW/H2iIt/GAmgtaaQAZB/n6Q0k7bDz09tFnmE5Gw8O0fuX
         vP5gym4y2cqXc5ZdqHGSMrMRRtvq1oeK8me5rCXSotplCbiYpuMz6mARkeWiS7oEPBed
         /bB1r0TNXRHM7vQ8HuX1+l0epfWDkmZ+B25SPW0CBjwKlq0B0lQIbgyc8G3XteY6Pozh
         GZrw==
X-Forwarded-Encrypted: i=1; AL+hErEpve/lMIMCvUx0qcRBqekKPHBtJAF4mk+2vM8cKedhG2L/B9MdHdLmnKbxVGHGUfKzXTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlQdxc/V50/jVe76Wu06S8F0CqR0i+J3BlDBjQLlLj5dpFwcTG
	lrCTS1GJZlMynnzIfAQtiaaxqGA6HhiLcPIJ0aeLPuCzSiZIjv5DgyT5
X-Gm-Gg: AZFdTZfp33nK5lO1+rC0seb4Ul3keGMzgcuZEC74uP/+bLHVrlP+vVHWQd51AXXzmah
	swMlHxV/jcLbx0QX0knHA0zJJ+Z0lo1durfOxk9tldx1GVfP/8D+AS4C/Ij+PNYCCg3GtUy7LWw
	E5HmrELpvAF+oAQxBv5jqq2G8BWU70PGTULOeybXSEk5/Z9ZsPihUp09olAJq53m/kiuV0FuyTq
	adea+gdqvxYGkROpLBVvagqxKjnV+QLjwslHIrhohbY6D2Vv+rEhdyRpHxnL6vt0LPZeuyZv0/p
	qBveFBjqlc5Gb4bYKFI/cIoOhVqj9EmePrzZYcVgMRKQfvhDnVdiTQG6ePOSmlgaSKCkugT1oWc
	1YT5QpzNeSQrUy84cVNdqEZDA4mQZ0EHkkv4W+h9fspbsg7IlZ/i9krZ+eZEhGdPnrLqt3pJ3uI
	DPSXYHbU/XBrhWfSTe8VbbVANZofo4rEzgrZZxTzsopAOAe0VfZSIULXwinZrIfARPAqazhLc57
	DpZ609VMrcuHuQkVj0M7mPfNOCH3eb/IYs7BotRhTycbsSJ2n99RE/fzmtcXHM1hqntbD4UgV5s
	pz06SfsH0F1FiRvzqLkDoOME8yjwc0wgB+72PG71doXLTD3ahjO5YcI70ywKr769Kmi4yNFwl66
	YEEZz1xbunmNOIWMSMQyzImLEyFW1sFoTaAYpveaFfbDVP1Jz6A0fUGY=
X-Received: by 2002:a05:6102:b15:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7dd9088bb6fmr260768137.13.1797662780497;
        Fri, 18 Dec 2026 22:46:20 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35922cf99sm227657241.3.2026.12.18.22.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:46:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:46:16 -0800
Message-Id: <DNOI9QK4NOK4.1LZNQ16ROF6OO@gmail.com>
Cc: "Alan Maguire" <alan.maguire@oracle.com>, <bpf@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 2/3] libbpf: Reject split base BTF in
 btf__relocate()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <John.Earle@Blackchamber.io>, "John Earle via B4 Relay"
 <devnull+John.Earle.Blackchamber.io@kernel.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io> <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 04:34 PM John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org> wrote:
> against split base BTF has therefore never worked, so reject it with
> -EINVAL and a warning.

-EINVAL is enough. kbuild distills module BTF only against vmlinux.

> +	/* Base name offsets index base_name_cnt[], which is sized by base BTF's

No text after /* in a multi-line comment. Same in patch 3.
Drop this comment. pr_warn() says enough.

> +	if (btf__base_btf(base_btf)) {

This checks only the new base. The old base has the same bug.
With the BTFs from the 2nd test in patch 3:

  btf7 = btf__new_empty_split(btf6)
  btf__relocate(btf7, btf1)
    r.str_map = calloc(2, sizeof(__u32))    <- btf6 has only "m"
    btf_relocate_map_distilled_base()
      r->str_map[5] = base_t->name_off      <- "s1" of btf5, overflow

Reject both.

No need for 74 lines of selftest for two argument checks. Drop patch 3.

The repro is contrived. br_netfilter doesn't need bridge as a base.
Pls fold patches 1 and 2 and resend as [PATCH bpf-next v2].

diff --git a/tools/lib/bpf/btf_relocate.c b/tools/lib/bpf/btf_relocate.c
index e55dd75..5ccff92 100644
--- a/tools/lib/bpf/btf_relocate.c
+++ b/tools/lib/bpf/btf_relocate.c
@@ -452,8 +452,12 @@ int btf_relocate(struct btf *btf, const struct btf *base_btf, __u32 **id_map,
 	__u32 id, i;
 
 	r.dist_base_btf = btf__base_btf(btf);
-	if (!base_btf || r.dist_base_btf == base_btf)
+	if (!base_btf || !r.dist_base_btf || r.dist_base_btf == base_btf)
 		return -EINVAL;
+	if (btf__base_btf(base_btf) || btf__base_btf(r.dist_base_btf)) {
+		pr_warn("base BTF for relocation must not be split BTF\n");
+		return -EINVAL;
+	}
 
 	r.nr_dist_base_types = btf__type_cnt(r.dist_base_btf);
 	r.nr_base_types = btf__type_cnt(base_btf);

pw-bot: cr
