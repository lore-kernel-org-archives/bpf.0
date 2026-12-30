Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617065;
	b=SAWkZ00bE7/UV3CFz+V/CDosTN/VydFHqjCf13wbe4rskx9oj1gMGqYEEiOnS7fvkJWf
	 To822y/9Fda4x2MsbYhmCnferDXuR9kAgvg06KCtkAZNIH03k/0y5SzUxLn4WPW/Kr5PY
	 PBpZjO7areO5rSnp8dG8gIjP/i+NaxnYlyQK0Z4GbotcyD/Pj7oma6Ak18gZByjrWNUj9
	 GtDj1ZA2hKS6OUf5UROQE0P4aJ9tvYejXNLwu3DMH1boPhvGi363T94psFGC7Yj4Tlkmx
	 iaXSmS+4Ft9ld6FgNyZFuskH0E9pbYt5eyAAvSQXRdMjhySSJIOjhhWR3zG9JyE9wZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617065;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=nnKwI6RYP86wbwnrE097thKj8EQCInaLwiweFgCbTEw=;
	b=DYHhZiIseOMFGPxHS8k9OiHkcf8AGfWC/FQ+5OLhGhLrXveMa40Ul2EyiNVzYSU+0YUa
	 BavLrTxBTr6a+48Vhh3oc6C3Jw/9HvlfDomlEjwaj/xsk2GQQQpUynBOB1CktMIs/YUr9
	 1shpc5XaMkM8VCwC54ZJbMaZlqHpNYNIiPnM2eu4vzGKyabbr2BAzCXM23kozyqr3SkqK
	 9uivJEBy3vtEjevoQmnyjiGAUqv4XuLhrx7lGNM3msqJPkNfFk0ejfG2s4jm0n6Cz3nBp
	 iRb2V1aEGGdvmn3Qkbtgcv14o4qEmnFoHVp/kCmGoyI3zHkAi36/zpz+I9CX4AcWqpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tatd02mm;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43463606A335;
	Wed, 30 Dec 2026 07:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43463606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tatd02mm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tatd02mmSFJ7wM0t6ZdJxDc18xq9yyZu/FeXRvCMWsIbqmmQimnL+vePA2hd6iiqEwyhdPePMDGxH
	 3rCdkIGkJsao1xHSNLDQ4KghXx7Ptg/GYVtFP0jgn7JNz63zk7rCSbtMB4xU1kk/9WW647N5p9lKBQ
	 BDHyb2ngJQQZJuhU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b34b7e060b-c6407;
	Wed, 30 Dec 2026 15:50:56 +0800 (CST)
X-RM-TRANSID:2ee26b34b7e060b-c6407
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.19] (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b34b7de288-3d8d1;
	Wed, 30 Dec 2026 15:50:56 +0800 (CST)
X-RM-TRANSID:2ee46b34b7de288-3d8d1
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next 0/3] bpftool: Insert TCX programs before or after a given program
Date: Wed, 30 Dec 2026 15:50:55 +0800
Message-ID: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com>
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

bpftool can only prepend or append a TCX program. Allow users to
insert a program immediately before or after another program on the
same ingress or egress chain by specifying its program ID.

Given the ingress chain 10 -> 20 on eth0, either command below
produces 10 -> 30 -> 20.

  bpftool net attach tcx_ingress id 30 dev eth0 before id 20
  bpftool net attach tcx_ingress id 30 dev eth0 after id 10

Use the prog_id shown by bpftool net even if the reference program
was attached through a BPF link. In this example, "bpftool net detach"
still targets program 20 at the tail of the chain.

The first patch fixes two existing bugs in "bpftool net attach".
An empty option can replace an XDP program, and "prepend junk"
silently prepends a TCX program. The second patch reuses the check
for an empty option and adds "before" and "after". The last patch
tests both options with bpftool.

The new selftest and four tc_opts ordering tests passed with a
focused build of test_progs on x86-64 running a 6.6-based kernel.
Packet counters on a veth pair confirmed the order on both hooks.

Xia Yan (3):
  bpftool: Reject empty options and extra arguments to net attach
  bpftool: Add 'before' and 'after' to TCX attach
  selftests/bpf: Check TCX attach order with bpftool

 .../bpf/bpftool/Documentation/bpftool-net.rst |  44 ++++++-
 tools/bpf/bpftool/bash-completion/bpftool     |  18 ++-
 tools/bpf/bpftool/net.c                       | 115 ++++++++++------
 .../selftests/bpf/prog_tests/bpftool_tcx.c    | 124 ++++++++++++++++++
 4 files changed, 253 insertions(+), 48 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpftool_tcx.c

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e


