Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807713;
	b=0JefF+EgWfWeQ4CixJJ82EjEAd5bwGh3LWXjWmuV2mlt1JhHrxjQLNHY1mAr+GcIECPz
	 KBnsSd660O59GYZJdduPs0uIhWz0gAiMvHxpArd2kOROuyeBOVbXXeobZByCVozFfZg6l
	 8+IoBATBuTkW+7/MUc/ntfGSAQJ1me23+k1dj+cu7hqp3cE56B/JhFQuuDkHB3H/SkvLm
	 tCCwKyzx8Ay03YG1nbvkSUp2u88Wod9phccKGeWmOsyDbRZlCN3EYM2IdNH0mfYHtYPEf
	 vthNTZKUH6rtVyF7qV076DhJpX591aBGMl2UlKpbE7l4PpdQRC2Qy5Wu8JNvs7VGlaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807713;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XH6PEWpKDEGhmAXJgOwV9BzU0DlGx6BkzGrFKmWHF6c=;
	b=yaQG4o3uTttr6RG0dl57WmNRD5olygHuIRkQXTWpwQ9xrinuf2d935LFyfSURR5oA23C
	 01okXmw+KtGIpi8VKMJ4lMx/g1dNtjaFYmhbWDdx4SgZYoPqMlcxmxd+SRswDwZMD9Zrk
	 qjvqXrdG8/vVk7iLLSM/X5R/mpRQFryGq4wTkB9HCIGOe8Rj8P2hovIMwRzYNBgKO0CAN
	 im2/zItg5Yf+J1GcXnNnFi17yAIws3fQbZkKISgOYNVPrgv9GGmjbbD+RrODNV9XSdKG8
	 2z4bFDZ8p9ZXVEZHFKf+jNCEgSSrU6ko3BjEvW+E8un5YOHui2yorEttGJzJYAQyM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=G8qukRWn;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (unknown [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3054B606A684;
	Fri,  1 Jan 2027 12:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3054B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=G8qukRWn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=G8qukRWnJdyGSLbO72ub0xR3QOrEnjIDn6OS/Pfr/WL02PN/DPpzQTgsRgrmDb9q3xYpDHvyc2xQq
	 pjEWl1DKnR+44l3qLGdWI/rtT0Bwi6IvjJIP5cN/38A62NTbIe2q7oM3bFmgKVrulk3Xe8obRgwmxN
	 8C5CcbcDW23xfTik=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b37a09371d-67058;
	Fri, 01 Jan 2027 20:48:21 +0800 (CST)
X-RM-TRANSID:2ee36b37a09371d-67058
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b37a093d7c-e4ebf;
	Fri, 01 Jan 2027 20:48:21 +0800 (CST)
X-RM-TRANSID:2ee56b37a093d7c-e4ebf
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next v2 2/4] bpftool: Reject trailing arguments to net attach
In-Reply-To: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
Date: Fri, 01 Jan 2027 20:48:21 +0800
Message-ID: <20270101124821.822fd55ae1d04112.tail@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Extending do_attach() for relative TCX placement exposed a missing
argument check. bpftool silently ignores anything after "prepend"
or "overwrite".

Given a TCX program on lo, the first command prepends another one.
With a generic XDP program on lo, the second replaces it. Here
$p and $xdp are the IDs of the new programs.

  bpftool net attach tcx_ingress id "$p" dev lo prepend junk
  bpftool net attach xdpgeneric id "$xdp" dev lo overwrite junk

Check for trailing arguments after validating the option and before
changing the attachment.

Reproduced in a fresh network namespace without kernel changes or
fault injection. With the first two fixes applied, both commands
failed without changing the TCX order, chain revision or XDP program
ID. Both worked without "junk". With the full series applied, the
new TCX selftest confirmed that "prepend" cannot be combined with
"before".

Fixes: 04949ccc273e ("tools: bpftool: add net attach command to attach XDP on interface")
Fixes: 999b2395e3c3 ("bpftool: Add 'prepend' option for tcx attach to insert at chain start")
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
---
 tools/bpf/bpftool/net.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
index 6ea1bfce8a02..143b71953583 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -754,6 +754,11 @@ static int do_attach(int argc, char **argv)
 			err = -EINVAL;
 			goto cleanup;
 		}
+		if (argc > 1) {
+			p_err("unexpected argument: '%s'", argv[1]);
+			err = -EINVAL;
+			goto cleanup;
+		}
 	}
 
 	switch (attach_type) {


