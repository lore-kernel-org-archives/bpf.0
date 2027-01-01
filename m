Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807711;
	b=iW1unv5ffoOMUmXyofZ2PRVN9pBrjw1eUkOW33eED76Dmvmdz4e08FrfQUrenH8c/DfR
	 aGAJ/Zsl/OKU44rBPiQ9RcxzLNiL+Yk9Gz1kvhiDFT74kGfy1wyeoeXeMdEu/hH3qtFf6
	 IXtPZRg4VJJplpsdBLZFDXXIvKJU/gweUpDBV+TEHtWwCUx0Qi6Zq82aXbuMAea8brO1z
	 0gWjBU4NXIosBdilMwTluFXK1ZDibDoRgrQayVEXx9EviYlOOeKy/Q426AxkCfI5QTe4d
	 f3xReVKfwzj5nAzdWuLvY/SAW45fPakiJp1W/2rH6G1rkekZh7FGmObgv9HWBwP8+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807711;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=Of+BhKDLTQHeZ7KMqBtKdp6kdRNSxmqBb0RtTcOVb3c=;
	b=qTqk13CeWErmw5xVt7lkysVstrYUwg1gGExqEkYueOYdhQ9CHge7Vi/RAzCdN/9j62tz
	 oATcu9j1NRT1ZjBy8tlCXkq1oZZuRyBhDNkyrESTX6T0HSXzN3XA+veU7Q4nguuc1FKiQ
	 RsXTOXHqmTz6jXdBvjE/Osp7KiO4rMIr6ehcUKukLlKv8CDR9/mtxJIKaApFiX4wJitOv
	 wpbDBZ0SthQ9LJ+7I+kfrxduggFq5D7AzCCNqrIvyrKedExpo3ehEicwLuaLkfuD9K7Zl
	 9TQwP1vQEphBUc1BMqYdwrvV0c+oEPX1OjPM6XHCNMmFi3K55RFZ8GUEe01Iym0YTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=BWZSy8a7;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62E43606A31F;
	Fri,  1 Jan 2027 12:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=BWZSy8a7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=BWZSy8a74dM0gK/+I4DVdEIX+N5EBBEd33/krCAMW6diNYfMX/dHRWr0gzgG4rDie52WnH8UjyxNs
	 HMeafPG3a0E4wtO78YkXP2d7/fq8KpOGIHFkimlp8H9dZxKfzVASwpziVdH9+D0oH7A+G3vkmfGInQ
	 jhS5n1biiwEbTthA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b37a09170e-d7664;
	Fri, 01 Jan 2027 20:48:17 +0800 (CST)
X-RM-TRANSID:2ee26b37a09170e-d7664
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b37a08fa3c-e3a92;
	Fri, 01 Jan 2027 20:48:17 +0800 (CST)
X-RM-TRANSID:2ee86b37a08fa3c-e3a92
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next v2 0/4] bpftool: Insert TCX programs before or after a given program
Date: Fri, 01 Jan 2027 20:48:17 +0800
Message-ID: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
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

bpftool can prepend or append a TCX program. Allow users to insert
one immediately before or after a program already on the same
ingress or egress chain.

Given the ingress chain 10 -> 20 on eth0, either command below
produces 10 -> 30 -> 20.

  bpftool net attach tcx_ingress id 30 dev eth0 before id 20
  bpftool net attach tcx_ingress id 30 dev eth0 after id 10

Use the prog_id shown by bpftool net even if the reference program
was attached through a BPF link. In this example, "bpftool net detach"
still targets program 20 at the tail of the chain.

The first two patches fix the option parser used by net attach.
An empty option can act as "overwrite", and "prepend before id 20"
silently prepends the program. The third patch keeps both checks
when adding the new placement options.

The new selftest and four tc_opts ordering tests passed with a
focused build of test_progs on x86-64 running a 6.6-based kernel.
Packet counters on a veth pair confirmed the order on both hooks.

Changes in v2:
  - Split the empty keyword and trailing argument fixes.
  - Reject empty attach types, program selectors and "dev" keywords
    as well (Sashiko, Tianyi Chen). Keep the checks in net.c.
    With the proposed change to is_prefix(), "prog tracelog ''"
    in a JSON batch aborted instead of returning a JSON error.
  - Test the empty "dev" case reported by Tianyi Chen.

v1: https://lore.kernel.org/bpf/20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com/

Xia Yan (4):
  bpftool: Reject empty keywords in net attach and detach
  bpftool: Reject trailing arguments to net attach
  bpftool: Add 'before' and 'after' to TCX attach
  selftests/bpf: Check TCX attach order with bpftool

 .../bpf/bpftool/Documentation/bpftool-net.rst |  44 +++++-
 tools/bpf/bpftool/bash-completion/bpftool     |  18 ++-
 tools/bpf/bpftool/net.c                       | 127 +++++++++++------
 .../selftests/bpf/prog_tests/bpftool_tcx.c    | 128 ++++++++++++++++++
 4 files changed, 267 insertions(+), 50 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpftool_tcx.c



