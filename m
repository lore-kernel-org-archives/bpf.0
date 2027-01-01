Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807711;
	b=UfZhrl6baY9wfutqzjaGZgMub7gUnIVfzUamAuHpltzpKw8RaT0pvJDzDRiblKD0L9o1
	 KlqfTip1n71CxNo/2CvtNeCWU17MgLXa6dQ9JW07KmjqY+SJ9XEtAMlmGpDC1n45JkdyZ
	 3Rn4nkGdpcukWR4NAuyg6RxzoEzFkl9hQuDjxiVwV5nyiqNID6kaTe1RJpKfndgs8HLNk
	 ZcV+GZiYfXZJziTMVJcYSHCU1PDIHoc+UA7uEyBEApU6UTH1befTQyYzfaIWMKDo2JB2n
	 rv5ffuJPKqtBsk4FT5aitSRpa7ISD6uVYuz2yeO4fIoMDQPVCvyDI/WlO2iyGstWHkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807711;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PcxvkX7MuK+KiTbxEyJueSCM7QzEZyyo0wYUvUxgsy0=;
	b=sj/PF7JLy7jxXPRlB2tBU87hwUljV5MH/5wlQbHFDcp+qUWs+2ziCSciekyotqGAuLlB
	 N7kaoN6uJkYwQMGGil8ZAAVJd1BZNRaFyR0Hyk7qSDUIkxnoY/mfE6BRpcB+R//StA07W
	 rdsURgLSLEE4H8WVu9Lif7/TUa0sbcIFD1Q2BHeynQQ2CdEIuHn2/TxkICUYEemtAGJUf
	 H21jMhsFYQfZq9xLR/QS3HjQOPEGu5SYV0qcOn4KxhNBTMUAnaC5P2gUUJa1TzOP9sG9U
	 nvSnu8QDjN1ejQtBqSFzPzpT4CRwOkSgg07kqWvvlW/iAE3GnOv4d3WGqbf5xpFR3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=aKfXgq1A;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6086606A683;
	Fri,  1 Jan 2027 12:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6086606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=aKfXgq1A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=aKfXgq1AV+E3SZqjZMYf8ZS0gwDyrKLp/dVk9mDAuI/juWqKJBcmS6QSoqLN3aKAMOKm2NKbyMJ2Q
	 C9jUlsBMR0k0yGX8BGMeCY6uzPiDZc+escxMnGrj3CF3TzT1WUKy+edyI5xrSzzXbbni2VsZJjdi2I
	 kazevxZh31XVegew=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b37a093015-3c023;
	Fri, 01 Jan 2027 20:48:19 +0800 (CST)
X-RM-TRANSID:2ee86b37a093015-3c023
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b37a091ef0-efd94;
	Fri, 01 Jan 2027 20:48:19 +0800 (CST)
X-RM-TRANSID:2ee16b37a091ef0-efd94
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next v2 1/4] bpftool: Reject empty keywords in net attach and detach
In-Reply-To: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
Date: Fri, 01 Jan 2027 20:48:19 +0800
Message-ID: <20270101124819.822fd55ae1d04112.empty@cmss.chinamobile.com>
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

Testing net attach while adding TCX placement options showed that
an empty option could replace an XDP program. Tianyi Chen found
that an empty argument could also stand in for "dev".

With a generic XDP program on lo, the first command replaces it
with a different program ($xdp). The second prepends the TCX program
with ID $p even though the argument in place of "dev" is empty.

  bpftool net attach xdpgeneric id "$xdp" dev lo ""
  bpftool net attach tcx_ingress id "$p" "" lo prepend

is_prefix() matches an empty string against any keyword. Reject
empty attach types in net attach and detach. Check the "dev"
keyword in net_parse_dev(), which also handles net show and list.
In net attach, check the program selector and the optional argument
so that "" cannot select "id" or "overwrite". Keep these checks in
net.c to preserve the behavior of non-network commands.

Reproduced on lo in fresh network namespaces without kernel changes
or fault injection. With this patch alone, both commands failed and
the XDP program ID and TCX chain stayed unchanged. An empty string
in place of "dev" no longer detached the XDP program either. "over"
and "pre" still worked. The new TCX selftest passed with the full
series, including the empty "dev" case.

Fixes: 04949ccc273e ("tools: bpftool: add net attach command to attach XDP on interface")
Reported-by: Tianyi Chen <hi@tychen.cc>
Closes: https://lore.kernel.org/bpf/179865921387.221884.17026784073691919368@tychen.cc/
Link: https://lore.kernel.org/bpf/sashiko-outbox-292449@kernel.org/
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
---
 tools/bpf/bpftool/net.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
index dba28755d284..6ea1bfce8a02 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -93,6 +93,9 @@ static enum net_attach_type parse_attach_type(const char *str)
 {
 	enum net_attach_type type;
 
+	if (!*str)
+		return net_attach_type_size;
+
 	for (type = 0; type < net_attach_type_size; type++) {
 		if (attach_type_strings[type] &&
 		    is_prefix(str, attach_type_strings[type]))
@@ -622,9 +625,10 @@ static int query_flow_dissector(struct bpf_attach_info *attach_info)
 
 static int net_parse_dev(int *argc, char ***argv)
 {
+	const char *arg = **argv;
 	int ifindex;
 
-	if (is_prefix(**argv, "dev")) {
+	if (*arg && is_prefix(arg, "dev")) {
 		NEXT_ARGP();
 
 		ifindex = if_nametoindex(**argv);
@@ -633,7 +637,7 @@ static int net_parse_dev(int *argc, char ***argv)
 
 		NEXT_ARGP();
 	} else {
-		p_err("expected 'dev', got: '%s'?", **argv);
+		p_err("expected 'dev', got: '%s'?", arg);
 		return -1;
 	}
 
@@ -707,6 +711,10 @@ static int do_attach(int argc, char **argv)
 	}
 	NEXT_ARG();
 
+	if (!**argv) {
+		p_err("empty program selector");
+		return -EINVAL;
+	}
 	progfd = prog_parse_fd(&argc, &argv);
 	if (progfd < 0)
 		return -EINVAL;
@@ -717,6 +725,11 @@ static int do_attach(int argc, char **argv)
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


