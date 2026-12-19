Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696384;
	b=XeUjU0z7sY26eIVitzZccZObn1SX2B8B4JTuKwmtXdo8vvA7yBQQM0617soKpfaZdSCR
	 BTVXFj72DmWjQvvcNXqrwrudlZXtKk604FXBK4hqv1cr1/yUHhYhZcjr9OZ9rVeKeZHle
	 mXez8XxPUQjN4lv5eiM4zVn3gFuCCQNZPUpaEkr/CR+OmGE2AQpiAbGhPuvLECjo+iOEf
	 tEzGJuEhY9CqsJO81UuMEhBpvi9tS6ugTqMlDEAWEi7tm1Ujm1Mbuhn65Hjpsnb9zLKo9
	 o8pXvqUL3DulHoYxasJMYmredDkRgbJE+kOLepFiS62ZhpEutoimzpUbIe7FOF5E9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696384;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IyczbXhCFiLaMkWtqOcuP7GbRuiHsQF5ZEbH3b2xlao=;
	b=hIiraatc18Gbxd9hvtz9qyEE/eQvZd4QUSb9QscoGkbXQI+6ceeV+FhLK14qcUlZIgxx
	 OcFJ6oCHpH8Q1LGlTu1hSwIs9ZcgtOh0Da302jS57JHreB/NSWfav5DeCTUWVf4pjKIwc
	 X3P5344+ywxj24yycIN2yvSs/BZmr5PMcKqYuBtd0bRxQOuZs30e3k4I9XZnWq4x+f69Y
	 v3PB+ikdqD7EmF2kLWSqYhMW/VNsjk1+TiFiapIrNqBG2xe6lsOEzrxPiYVYrbBkYnNKH
	 +fkVL3qThsSWhNNUuINn0uPFZhZR5kBQq5cvPhkpElZNXD36AA3s0ooySsR7QbGg//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7865B606A339;
	Sat, 19 Dec 2026 16:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7865B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMA2HUd7qyZr2igpAA--.14201S2;
	Sun, 20 Dec 2026 00:06:19 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wDn7xd4qyZrh_MOAA--.35S2;
	Sun, 20 Dec 2026 00:06:17 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v4 0/2] Free BPF graph roots without taking the object lock
Date: Sun, 20 Dec 2026 00:06:14 +0800
Message-ID: <20261219160616.2099464-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IAEQrMA2HUd7qyZr2igpAA--.14201S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvdXoW7GFWxWFWrAr4fZr1UKrykXwb_yoWkWFbE9F
	yktFyDCw4UXFn7Ka4qkrs3ArWUK3yfJrW0y3WDGrW7Gr13ZF45JrsrXrW3X3WkWa1UGrZx
	uFnYvrZYyrnxWjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbhkYjsxI4VWDJwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E
	87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24V
	AvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l
	5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8JVWxJwAv7VCjz48v1s
	IEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4U
	M4x0Y48IcxkI7VAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7
	Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UXSdkUUUUU=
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


base-commit: b53684baf32aca21a7c67149cace1ce00fdf6933
-- 
2.34.1

