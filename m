Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015135;
	b=I3m2TCGvSSN4MQU3xlepzemORknkqeqlCUpSF110k3je46WpC3WAZvJWX7HzTd/pNG1c
	 DDjnQynpDZ6lMESo+iejhK/0lDW4rd5pC9iC+LtRXQC6t9X3a4fqfgVh0AL5f52lBcwWh
	 sKxLUxZLOhkVjugWcSigONLMvG9RaHq0aXfLU1XORUHWeCOlDTBuCdd6xGnNBjay8pg8+
	 iaA23kllXhk5MrTPe2EnMvA2KyUAgtRCkXrVCzKU2HNLlNTDs84p4G2CLcxj/CtmwKzIJ
	 4OaA+8FmdyDKU4eSori2Lzr+g0J5xFLzVwYHdGE3Dh6RGcKmKXFwJkZCzAdc2BjfFJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015135;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=U4Tn7dIKv3Zo5+W1xSe4omt5fGtAs8jSwUY4SEfj27Q=;
	b=loAyKwiHxkHJf1yUSBf4BaxdRax8qJeMPW10QUs7ShgZ8WxjCuL8mt68zh9PuPgx8I+X
	 3lzds/VtI+GkPKif6c03vrQAgu4krJ85Jgo3JpbiLK4K9+dYEP1t5zSVFYi9Y4lzzQGWi
	 M1mHO7ZA/y2VnRlOEl9easv1C3q7KLP/J5ZvrGi4pAPq+73ekAMdACYWE4LX83i2ecnb1
	 HLJy9QSk0X/bwaMhlRZQPm87l4oVBN4whvbdRy/cblmuMTYnTnL0KIcIUyMz9/OZ7f/Zd
	 gpuChHSI41frlO8m+yACzdHB4tFRTJMhNqXJZcYSivGNZug3hIggCjjV+zS1ccTixQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 519F5606A31C;
	Mon, 30 Nov 2026 05:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 519F5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxNrUaBA1rUykkAA--.8490S3;
	Mon, 30 Nov 2026 13:05:31 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxxMwZBA1rri44AA--.18425S2;
	Mon, 30 Nov 2026 13:05:30 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v3 0/2] selftests/bpf: Fix uprobe_autoattach test
Date: Mon, 30 Nov 2026 13:05:26 +0800
Message-ID: <20261130050528.21781-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJDxxMwZBA1rri44AA--.18425S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoW5tw45Xr4kCw4xWFW3KFyrZrc_yoWxXFcE9a
	yI9F97Aa9ruFyayF1j9F1rAryDAFsxJrW7tw4qqFW5Jr17ur4DtFs5Gr4rW34jga13JrZI
	q34DAFW3Zr4avosvyTuYvTs0mTUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbSxYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r12
	6r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2eT5DUUUU

Changes in v3:
- Remove bpf_arch_regs.h and Makefile.skel changes, relying on the
  skeleton taking the size of a[] from BTF instead, as suggested by
  Alexei Starovoitov.
- Use snprintf() to keep the original "arg1".."arg8" subtest names
  in verbose output.

Tiezhu Yang (2):
  selftests/bpf: Fix uprobe_autoattach test
  selftests/bpf: Define FUNC_REG_ARG_CNT for LoongArch

 .../bpf/prog_tests/uprobe_autoattach.c        | 25 +++++--------------
 tools/testing/selftests/bpf/progs/bpf_misc.h  |  2 ++
 .../bpf/progs/test_uprobe_autoattach.c        |  2 +-
 3 files changed, 9 insertions(+), 20 deletions(-)

-- 
2.42.0

