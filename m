Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617067;
	b=xEAVjrcUQAEoOPnNGnOQIwcFuGQaNa2iC4qeYbp5TF893EfHmB9Vt49T0R/F8ypZRENb
	 rnJpzJaeOpnbiTUx4yL45vJpE/gw2f6C7mAeCthOHrX5x/JxqpnYHIKj4Vtw4MUS/dIxX
	 3V/8+5s9Yeh3CA0ydsUFZcsFO39KV2zOxpRA6zcJB5435zep5AWSaQUwoqsQ37UC6Aobb
	 wDNE8ydnD00SfWDjtH6rE+V50SJ4pO5BBjEHdJh/ar/EyS1wVrAju0uKnBpnef6HzFnp4
	 IFMmphBYbKJlssykSGgPmbBXRWMSrFY38RdgRzyS2+Fcwz58052xX3M7updFAfxkmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617067;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rlYAcwhRchxymUwh2A8pEBsUjWd3spWSZXX4/vLOcDk=;
	b=ZgqoeLwLSPnamriwAjmmxSdSQZtXMVr1D0PJd5Bkm5vSeicpeOtFOHKVwEaGrB0Job/b
	 8ApYp9emDAQcKxpj0cFlM7B66oFIJGmZ4wdhL+AqU9iaLDs4rs4gvHm6Xheq5jH24DEFU
	 A+AwbLCUiu7TnxLLtLUyK9GpQpK47Mm3EI/YNVqdjG7CE4On9MXMXcAtOzMoBWD869EGm
	 dA6jiNoyIYQzOQEqViFSmFTzgOKZCenjl9ON1HTgwvW1MiK1WF0aOgcX6VWs33c2R/2Ic
	 4PzmP7fLh7A/1trdgnzv6DTyAVzbR3TLNgLxrJ2MB/nXShqD6jz+GSpnrZV1z7ZkZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=rB+hSpcQ;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7B22606A697;
	Wed, 30 Dec 2026 07:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B22606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=rB+hSpcQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=rB+hSpcQk/jvySOA8UUr+cRwixc2O/Ct1h/Zvo07GK6k8yyL75R5wsQGjEpyXHMeKBCpGJGbhpNKH
	 HT/EmIOALmwqnPvARcV0VAFlnHR5nnspaSgrZzmgQr/rloWTTImQ2i0XpqCfS3G2oERiurTuXWKYDI
	 18Q28MFUoa7Yb7Ng=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b34b7e261c-8683e;
	Wed, 30 Dec 2026 15:50:58 +0800 (CST)
X-RM-TRANSID:2ee56b34b7e261c-8683e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.19] (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b34b7dfa9d-8d476;
	Wed, 30 Dec 2026 15:50:58 +0800 (CST)
X-RM-TRANSID:2ee56b34b7dfa9d-8d476
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next 1/3] bpftool: Reject empty options and extra arguments to net attach
In-Reply-To: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com>
References: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com>
Date: Wed, 30 Dec 2026 15:50:56 +0800
Message-ID: <20261230075056.e221eceb261d1f51.fix@cmss.chinamobile.com>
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

Extending do_attach() for TCX exposed two cases where bpftool
accepts an invalid command and changes the attachment anyway.

With a generic XDP program attached to lo, either command below
replaces it. In each case, $xdp is the ID of a different XDP program.

  bpftool net attach xdpgeneric id "$xdp" dev lo ""
  bpftool net attach xdpgeneric id "$xdp" dev lo overwrite junk

is_prefix() matches the empty string against "overwrite", and
do_attach() ignores any arguments after the first option.

The same trailing argument bug affects TCX. With a program already
on the ingress chain, this command prepends a second program ($tc)
despite the extra argument.

  bpftool net attach tcx_ingress id "$tc" dev lo prepend junk

Reject empty options and trailing arguments before attaching.

Reproduced in a fresh network namespace without kernel changes or
fault injection. With this fix alone, a standalone test confirmed
that all three commands failed without changing the XDP program ID,
TCX program order or chain revision. Valid uses of "overwrite" and
"prepend" still worked, including the "over" and "pre" abbreviations.
The new TCX selftest passed with the full series applied.

Fixes: 04949ccc273e ("tools: bpftool: add net attach command to attach XDP on interface")
Fixes: 999b2395e3c3 ("bpftool: Add 'prepend' option for tcx attach to insert at chain start")
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
---
 tools/bpf/bpftool/net.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
index dba28755d284..24cdf3bb5b92 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -717,6 +717,11 @@ static int do_attach(int argc, char **argv)
 		goto cleanup;
 	}
 
+	if (argc && !**argv) {
+		p_err("empty attach option");
+		err = -EINVAL;
+		goto cleanup;
+	}
 	if (argc) {
 		if (is_prefix(*argv, "overwrite")) {
 			if (attach_type != NET_ATTACH_TYPE_XDP &&
@@ -741,6 +746,11 @@ static int do_attach(int argc, char **argv)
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


