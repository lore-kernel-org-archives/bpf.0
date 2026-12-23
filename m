Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014245;
	b=Ud306GYdXJPRThYjtz0UN/smKCMOmDWeD8Rn7LJwqbfyNJZkSTyqix98mWfUSA3jTj4s
	 ijCSYWR8eQpqQmRKwdAJ8FZLP1lt5Bp+PDzxs5B3JHkCtqOI+VYMVp2WG9CCnrUCgjtzh
	 M1ddSRpzYGpwhRyFIi1zdM605RBtLNX4ik5AS4ZXOhKgzyA/CJS5BBgAuq1b36lDsEc9i
	 TyohB85/MihmbnGhG9M4bkpjwxi+tATZ32pl+30RLVFGEYcMeaj+86JPWKihXOjbDTOsL
	 0LMNZU53bChMBRb/6PuF5bnJ8Nbc5wxtKB+Kl9Lv8wIt2nKDhN1Nlw5unnAP615hgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014245;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YgeOf8gwqueR5DrQ2mcS6x6vnnMCiE0FpG4+tbtUPIc=;
	b=MxcEB8AaqdF7PZOsM8rh6AkBNrGyHDVgH4oKg+aNTfIGqnqxXpmA3frHz/bhxUzej78R
	 hn/UnXtGH7cF5+cN77/w50s12u/TQ110EIrLOoB+5RaUPg1RPRG0Qd3txBQDYYbxyKfJ4
	 /X9WjDWBMBDMzA3UUPZBNCa6qwJr3unPdnKazirZ1yNGPuT5Pl7MxgIMReAXJYEtvkEb8
	 qVhtV6IyTXgB3g4YfFo3LMPAoe7Th9YX55FtGHxgtlXFatLrWPC698DxZiZ/V33K3Fi2a
	 OnrFvV4Wh9vRaukKkp9GRM9cnSDGjvoL8i/bCfOtu2NlD5nHK07Lv3R0zVaFSagSQKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACE8E606A334;
	Wed, 23 Dec 2026 08:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAG7kcdhStr_eRDAA--.49222S2;
	Wed, 23 Dec 2026 16:23:57 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wAXEZkahStr18AeAA--.45211S2;
	Wed, 23 Dec 2026 16:23:56 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v5 0/2] Free BPF graph roots without taking the object lock
Date: Wed, 23 Dec 2026 16:23:51 +0800
Message-Id: <20261223082353.29507-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:IAEQrMAG7kcdhStr_eRDAA--.49222S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tryxtw1DZFWUZrWUtrW5ZFb_yoW8Jw4fpF
	W3Gw1ayFs7tF12kanxJw409ry5Jws5WryrG3W7trWrZr45ZFy8Xr10yryrur9FgrZ7JryF
	vay2qasYg3WUZ3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26F4j6r4UJwAv7VCjz4
	8v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4UJwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcV
	Cjz48v1sIEY20_GFW3Jr1UJwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IUbNtxDUUUUU=
	=
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

BPF list heads and rbtree roots can use a resilient spin lock, but
bpf_obj_free_fields() looks for a regular spin lock when it frees them.
If the object has only a resilient lock, cleanup skips both roots. The
containers leak their references, and nodes that survive teardown still
point to their old owners.

Patch 1 drains both containers without taking the lock once BPF programs
can no longer access the roots. Patch 2 adds a selftest that inserts a
surviving node into a new list and rbtree.

---
Changes in v5:
- Explain why backports of patch 1 require a3a81d247651.
  No changes to the code or selftest.
- Link to v4: https://patch.msgid.link/20261219160616.2099464-1-m202672221@hust.edu.cn

Changes in v4:
- Split the selftest into a separate patch (Kumar Kartikeya Dwivedi)
- Link to v3: https://patch.msgid.link/20261218105201.1446236-1-m202672221@hust.edu.cn

Quan Sun (2):
  bpf: Free graph roots without taking the object lock
  selftests/bpf: Test graph root teardown with a resilient spin lock

 include/linux/bpf.h                           |  6 +--
 kernel/bpf/helpers.c                          | 48 ++++---------------
 kernel/bpf/syscall.c                          |  8 +---
 .../selftests/bpf/progs/refcounted_kptr.c     | 44 +++++++++++++++++
 4 files changed, 57 insertions(+), 49 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e

